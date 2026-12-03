import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart'; // Wajib ada untuk navigasi
import '../../core/theme/app_colors.dart';
import '../../widgets/product_card.dart';
import 'product_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final productState = ref.watch(productProvider);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async => ref.read(productProvider.notifier).fetchProducts(),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // 1. Header (Lokasi & Notifikasi)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Lokasi Anda', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textSecondary)),
                          Row(
                            children: [
                              const Icon(Icons.location_on, color: AppColors.primary, size: 16),
                              const SizedBox(width: 4),
                              Text('Depok, Jawa Barat', style: GoogleFonts.poppins(fontWeight: FontWeight.w600, color: AppColors.textMain)),
                            ],
                          ),
                        ],
                      ),
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(color: AppColors.card, shape: BoxShape.circle),
                        child: const Icon(Icons.notifications_none, color: AppColors.textMain),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 2. Banner Promo
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.all(20),
                    decoration: BoxDecoration(
                      color: AppColors.primary,
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Promo Spesial', style: GoogleFonts.poppins(color: Colors.white, fontSize: 12)),
                            const SizedBox(height: 4),
                            Text('Diskon\n50% off', style: GoogleFonts.outfit(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold, height: 1.1)),
                            const SizedBox(height: 12),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                              decoration: BoxDecoration(color: AppColors.promo, borderRadius: BorderRadius.circular(20)),
                              child: Text('Pesan Sekarang', style: GoogleFonts.poppins(color: AppColors.textMain, fontSize: 10, fontWeight: FontWeight.bold)),
                            )
                          ],
                        ),
                        const Icon(Icons.local_drink, color: Colors.white, size: 80),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),

                  // 3. Menu Cepat (Ikon)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: [
                      _buildMenuIcon(Icons.restaurant_menu, 'Menu'),
                      _buildMenuIcon(Icons.discount, 'Promo'),
                      _buildMenuIcon(Icons.confirmation_number, 'Voucher'),
                      _buildMenuIcon(Icons.stars, 'Loyalty'),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // 4. Kategori Minuman
                  Text('Kategori Minuman', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      _buildCategory('Milk Tea', Icons.local_cafe),
                      _buildCategory('Coffee', Icons.coffee),
                      _buildCategory('Fruit Tea', Icons.local_drink),
                      _buildCategory('Non Coffee', Icons.emoji_food_beverage),
                    ],
                  ),
                  const SizedBox(height: 32),

                  // 5. Produk Terlaris (Integrasi API)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Produk Terlaris', style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: AppColors.textMain)),
                      Text('Lihat Semua', style: GoogleFonts.poppins(fontSize: 12, color: AppColors.primary, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const SizedBox(height: 16),
                  
                  // Menampilkan data dari API
                  if (productState.isLoading)
                    const Center(child: CircularProgressIndicator(color: AppColors.primary))
                  else if (productState.errorMessage != null)
                    Center(child: Text('Gagal memuat produk: ${productState.errorMessage}'))
                  else if (productState.products.isEmpty)
                    const Center(child: Text('Belum ada produk. Silakan tambah via Backend.'))
                  else
                    SizedBox(
                      height: 220,
                      child: ListView.builder(
                        scrollDirection: Axis.horizontal,
                        itemCount: productState.products.length,
                        itemBuilder: (context, index) {
                          final product = productState.products[index];
                          
                          // BUNGKUS DENGAN GESTUREDETECTOR AGAR BISA DIKLIK
                          return GestureDetector(
                            onTap: () {
                              // Pindah ke halaman detail sambil membawa data produk
                              context.push('/detail', extra: product); 
                            },
                            child: ProductCard(
                              name: product['name'] ?? 'Tanpa Nama',
                              price: product['price']?.toString() ?? '0',
                              imageUrl: product['imageUrl'] ?? 'https://via.placeholder.com/150',
                            ),
                          );
                        },
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
      
      // Bottom Navigation Bar
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: AppColors.textSecondary,
        backgroundColor: AppColors.card,
        currentIndex: 0, // Set indeks Beranda
        onTap: (index) {
          // Navigasi jika tombol Pesanan/Keranjang ditekan
          if (index == 1) {
            context.push('/cart');
          }
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Beranda'),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: 'Pesanan'),
          BottomNavigationBarItem(icon: Icon(Icons.notifications), label: 'Notifikasi'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Akun'),
        ],
      ),
    );
  }

  // Widget Helper untuk Menu Ikon
  Widget _buildMenuIcon(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(color: AppColors.card, borderRadius: BorderRadius.circular(16), border: Border.all(color: AppColors.border)),
          child: Icon(icon, color: AppColors.primary, size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: GoogleFonts.poppins(fontSize: 12, color: AppColors.textMain)),
      ],
    );
  }

  // Widget Helper untuk Kategori
  Widget _buildCategory(String name, IconData icon) {
    return Column(
      children: [
        Container(
          width: 60, height: 60,
          decoration: const BoxDecoration(color: AppColors.card, shape: BoxShape.circle),
          child: Icon(icon, color: AppColors.textSecondary),
        ),
        const SizedBox(height: 8),
        Text(name, style: GoogleFonts.poppins(fontSize: 11, color: AppColors.textMain)),
      ],
    );
  }
}