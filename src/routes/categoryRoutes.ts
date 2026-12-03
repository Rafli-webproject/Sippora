import { Router } from 'express';
import { getAllCategories, createCategory } from '../controllers/categoryController';
import { authenticate, authorizeRole } from '../middlewares/auth';

const router = Router();

router.get('/', getAllCategories);
router.post('/', authenticate, authorizeRole(['admin']), createCategory);

export default router;