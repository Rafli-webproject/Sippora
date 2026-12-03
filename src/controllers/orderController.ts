import { Request, Response } from 'express';
import { db } from '../db';
import { orders, orderItems, products } from '../db/schema';
import { AuthRequest } from '../middlewares/auth';
import { eq } from 'drizzle-orm';

// 1. Customer Membuat Pesanan Baru
export const createOrder = async (req: AuthRequest, res: Response) => {
  try {
    const userId = req.user?.userId;
    const { shippingAddress, paymentMethod, items } = req.body; 
    // items format: [{ productId: 1, quantity: 2 }, ...]

    if (!items || items.length === 0) {
      return res.status(400).json({ message: 'Keranjang belanja kosong.' });
    }

    // Hitung total harga (Ambil harga asli dari database untuk keamanan)
    let totalAmount = 0;
    const validatedItems: { productId: number; quantity: number; price: number }[] = [];

    for (const item of items) {
      const product = await db.select().from(products).where(eq(products.id, item.productId));
      if (product.length === 0) return res.status(404).json({ message: `Produk ID ${item.productId} tidak ditemukan.` });
      
      const price = product[0].discountPrice ? Number(product[0].discountPrice) : Number(product[0].price);
      totalAmount += price * item.quantity;
      validatedItems.push({ ...item, price });
    }

    // Menggunakan Transaction untuk memastikan integritas data
    await db.transaction(async (tx) => {
      const newOrder = await tx.insert(orders).values({
        userId: userId!,
        totalAmount: totalAmount.toString(),
        status: 'pending',
        paymentMethod,
        shippingAddress,
      });

      const orderId = newOrder[0].insertId;

      for (const vItem of validatedItems) {
        await tx.insert(orderItems).values({
          orderId: orderId,
          productId: vItem.productId,
          quantity: vItem.quantity,
          price: vItem.price.toString(),
        });
      }
    });

    res.status(201).json({ message: 'Pesanan berhasil dibuat.' });
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Terjadi kesalahan saat membuat pesanan.' });
  }
};

// 2. Admin Melihat Semua Pesanan (Untuk Dashboard)
export const getAllOrders = async (req: Request, res: Response) => {
  try {
    const data = await db.select().from(orders);
    res.status(200).json({ message: 'Berhasil mengambil semua pesanan', data });
  } catch (error) {
    res.status(500).json({ message: 'Terjadi kesalahan pada server.' });
  }
};