import { Request, Response } from 'express';
import { db } from '../db';
import { categories } from '../db/schema';

export const getAllCategories = async (req: Request, res: Response) => {
  try {
    const data = await db.select().from(categories);
    res.status(200).json({ message: 'Berhasil mengambil kategori', data });
  } catch (error) {
    res.status(500).json({ message: 'Terjadi kesalahan pada server.' });
  }
};

export const createCategory = async (req: Request, res: Response) => {
  try {
    const { name, imageUrl } = req.body;
    await db.insert(categories).values({ name, imageUrl });
    res.status(201).json({ message: 'Kategori berhasil ditambahkan.' });
  } catch (error) {
    res.status(500).json({ message: 'Terjadi kesalahan saat menambah kategori.' });
  }
};