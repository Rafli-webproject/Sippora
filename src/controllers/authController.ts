import { Request, Response } from 'express';
import bcrypt from 'bcryptjs';
import { db } from '../db';
import { users } from '../db/schema';
import { eq } from 'drizzle-orm';
import { generateToken } from '../utils/jwt';

export const register = async (req: Request, res: Response) => {
  try {
    const { name, email, password } = req.body;
    if (!name || !email || !password) return res.status(400).json({ message: 'Data tidak lengkap.' });

    const existingUser = await db.select().from(users).where(eq(users.email, email));
    if (existingUser.length > 0) return res.status(409).json({ message: 'Email sudah terdaftar.' });

    const hashedPassword = await bcrypt.hash(password, 10);
    await db.insert(users).values({ name, email, password: hashedPassword, role: 'customer' });

    res.status(201).json({ message: 'Registrasi berhasil.' });
  } catch (error) {
    res.status(500).json({ message: 'Terjadi kesalahan pada server.' });
  }
};

export const login = async (req: Request, res: Response) => {
  try {
    const { email, password } = req.body;
    if (!email || !password) return res.status(400).json({ message: 'Email dan password wajib diisi.' });

    const user = await db.select().from(users).where(eq(users.email, email));
    if (user.length === 0) return res.status(401).json({ message: 'Email atau password salah.' });

    const isPasswordValid = await bcrypt.compare(password, user[0].password);
    if (!isPasswordValid) return res.status(401).json({ message: 'Email atau password salah.' });

    const token = generateToken(user[0].id, user[0].role);
    res.status(200).json({
      message: 'Login berhasil.',
      token,
      user: { id: user[0].id, name: user[0].name, email: user[0].email, role: user[0].role },
    });
  } catch (error) {
    res.status(500).json({ message: 'Terjadi kesalahan pada server.' });
  }
};