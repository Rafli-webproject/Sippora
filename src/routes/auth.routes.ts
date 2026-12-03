import { Router } from 'express';
import { register, login } from '../controllers/authController'; // Sesuai nama file Andatroller';

const router = Router();

router.post('/register', register);
router.post('/login', login);

export default router;