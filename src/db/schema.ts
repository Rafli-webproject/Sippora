import { mysqlTable, varchar, int, text, boolean, timestamp, decimal, mysqlEnum } from 'drizzle-orm/mysql-core';

export const users = mysqlTable('users', {
  id: int('id').autoincrement().primaryKey(),
  name: varchar('name', { length: 100 }).notNull(),
  email: varchar('email', { length: 100 }).notNull().unique(),
  phone: varchar('phone', { length: 20 }),
  password: varchar('password', { length: 255 }).notNull(),
  role: mysqlEnum('role', ['customer', 'admin']).default('customer').notNull(),
  avatarUrl: varchar('avatar_url', { length: 255 }),
  points: int('points').default(0).notNull(),
  createdAt: timestamp('created_at').defaultNow().notNull(),
});

export const categories = mysqlTable('categories', {
  id: int('id').autoincrement().primaryKey(),
  name: varchar('name', { length: 50 }).notNull(),
  imageUrl: varchar('image_url', { length: 255 }),
});

export const products = mysqlTable('products', {
  id: int('id').autoincrement().primaryKey(),
  categoryId: int('category_id').references(() => categories.id).notNull(),
  name: varchar('name', { length: 100 }).notNull(),
  description: text('description'),
  price: decimal('price', { precision: 10, scale: 2 }).notNull(),
  discountPrice: decimal('discount_price', { precision: 10, scale: 2 }),
  imageUrl: varchar('image_url', { length: 255 }),
  isAvailable: boolean('is_available').default(true).notNull(),
});

export const promos = mysqlTable('promos', {
  id: int('id').autoincrement().primaryKey(),
  title: varchar('title', { length: 100 }).notNull(),
  description: text('description'),
  discountPercentage: int('discount_percentage').notNull(),
  startDate: timestamp('start_date').notNull(),
  endDate: timestamp('end_date').notNull(),
  imageUrl: varchar('image_url', { length: 255 }),
});

export const orders = mysqlTable('orders', {
  id: int('id').autoincrement().primaryKey(),
  userId: int('user_id').references(() => users.id).notNull(),
  totalAmount: decimal('total_amount', { precision: 10, scale: 2 }).notNull(),
  status: mysqlEnum('status', ['pending', 'processing', 'delivered', 'cancelled']).default('pending').notNull(),
  paymentMethod: varchar('payment_method', { length: 50 }).notNull(),
  shippingAddress: text('shipping_address').notNull(),
  createdAt: timestamp('created_at').defaultNow().notNull(),
});

export const orderItems = mysqlTable('order_items', {
  id: int('id').autoincrement().primaryKey(),
  orderId: int('order_id').references(() => orders.id).notNull(),
  productId: int('product_id').references(() => products.id).notNull(),
  quantity: int('quantity').notNull(),
  price: decimal('price', { precision: 10, scale: 2 }).notNull(),
});

export const reviews = mysqlTable('reviews', {
  id: int('id').autoincrement().primaryKey(),
  productId: int('product_id').references(() => products.id).notNull(),
  userId: int('user_id').references(() => users.id).notNull(),
  rating: int('rating').notNull(),
  comment: text('comment'),
  createdAt: timestamp('created_at').defaultNow().notNull(),
});