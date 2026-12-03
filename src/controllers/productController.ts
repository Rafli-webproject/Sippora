import { Request, Response } from 'express';
import { db } from '../db';
import { products, categories } from '../db/schema';
import { eq } from 'drizzle-orm';

// 1. GET Semua Produk
export const getAllProducts = async (req: Request, res: Response) => {
  try {
    const allProducts = await db.select().from(products);
    res.status(200).json({ message: 'Berhasil mengambil data produk', data: allProducts });
  } catch (error) {
    res.status(500).json({ message: 'Terjadi kesalahan pada server.' });
  }
};

// 2. POST Buat Produk Baru (Hanya Admin)
export const createProduct = async (req: Request, res: Response) => {
  try {
    const { name, description, price, categoryId, options } = req.body;
    const file = req.file as Express.Multer.File;

    if (!file) return res.status(400).json({ message: 'Gambar produk wajib diunggah.' });

    const newProduct = await db.insert(products).values({
      name,
      description,
      price,
      categoryId: Number(categoryId),
      imageUrl: file.path, // URL dari Cloudinary
      options: options ? JSON.parse(options) : null,
    });

    res.status(201).json({ message: 'Produk berhasil ditambahkan.' });
  } catch (error) {
    console.error(error);
    res.status(500).json({ message: 'Terjadi kesalahan saat menambah produk.' });
  }
};