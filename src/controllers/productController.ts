import { Request, Response } from 'express';
import { db } from '../db';
import { products } from '../db/schema';

export const getAllProducts = async (req: Request, res: Response) => {
  try {
    const allProducts = await db.select().from(products);
    res.status(200).json({ message: 'Berhasil mengambil data produk', data: allProducts });
  } catch (error) {
    res.status(500).json({ message: 'Terjadi kesalahan pada server.' });
  }
};

export const createProduct = async (req: Request, res: Response) => {
  try {
    const { name, description, price, categoryId, options } = req.body;
    const file = req.file as any; // Gunakan any agar tidak error strict typing

    if (!file) return res.status(400).json({ message: 'Gambar produk wajib diunggah.' });

    // DEBUG: Cetak isi file ke terminal untuk melihat URL Cloudinary
    console.log("=== FILE DARI CLOUDINARY ===");
    console.log(file);

    const newProduct = await db.insert(products).values({
      name,
      description: description || null, // Jaga-jaga jika description kosong
      price: String(price),
      categoryId: Number(categoryId),
      // Ambil path, jika tidak ada ambil secure_url (khusus cloudinary v2)
      imageUrl: file.path || file.secure_url || file.url, 
      options: options ? JSON.parse(options) : null,
    });

    res.status(201).json({ message: 'Produk berhasil ditambahkan.' });
  } catch (error) {
    // INI YANG PENTING: Cetak error asli ke terminal VS Code
    console.error("=== ERROR TAMBAH PRODUK ===");
    console.error(error);
    res.status(500).json({ message: 'Terjadi kesalahan saat menambah produk.' });
  }
};