import { Router } from 'express';
import { createOrder, getAllOrders } from '../controllers/orderController';
import { authenticate, authorizeRole } from '../middlewares/auth';

const router = Router();

router.post('/', authenticate, createOrder); // Customer buat pesanan
router.get('/', authenticate, authorizeRole(['admin']), getAllOrders); // Hanya Admin yang bisa lihat semua pesanan

export default router;