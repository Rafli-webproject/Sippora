import express from 'express';
import cors from 'cors';
import dotenv from 'dotenv';

// Import Routes
import authRoutes from './routes/auth.routes';
import productRoutes from './routes/productRoutes'; // Hapus titik di product.routes
import categoryRoutes from './routes/categoryRoutes';
import orderRoutes from './routes/orderRoutes';

// Import DB (Memastikan koneksi database terinisialisasi saat server berjalan)
import './db'; 

dotenv.config();

const app = express();
const PORT = process.env.PORT || 5000;

// Middleware Global
app.use(cors());
app.use(express.json()); // Agar Express bisa membaca request body berformat JSON
app.use('/api/categories', categoryRoutes);
app.use('/api/orders', orderRoutes);


// --- DAFTAR ENDPOINT (ROUTES) ---

// 1. Auth Routes (Register, Login)
app.use('/api/auth', authRoutes);

// 2. Product Routes (CRUD Produk & Upload Cloudinary)
app.use('/api/products', productRoutes);

// Health Check Route (Untuk memastikan server hidup)
app.get('/', (req, res) => {
  res.status(200).json({ 
    status: 'success',
    message: '🚀 Sippora API is running perfectly!' 
  });
});

// Error Handling Global (Jika ada route yang tidak ditemukan)
app.use((req, res) => {
  res.status(404).json({ message: 'Endpoint tidak ditemukan.' });
});

// Jalankan Server
app.listen(PORT, () => {
  console.log(`\n=========================================`);
  console.log(`🚀 Server berjalan di http://localhost:${PORT}`);
  console.log(`=========================================\n`);
});