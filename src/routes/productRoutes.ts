import { Router } from 'express';
import { getAllProducts, createProduct } from '../controllers/productController';
import { authenticate, authorizeRole } from '../middlewares/auth';
import { upload } from '../utils/cloudinary';

const router = Router();

// Endpoint Publik
router.get('/', getAllProducts);

// Endpoint Privat (Hanya Admin yang bisa tambah produk & upload gambar)
router.post('/', authenticate, authorizeRole(['admin']), upload.single('image'), createProduct);

export default router;