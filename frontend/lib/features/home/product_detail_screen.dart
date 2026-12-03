import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:go_router/go_router.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../core/theme/app_colors.dart';
import '../cart/cart_provider.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  final Map<String, dynamic> product;
  const ProductDetailScreen({super.key, required this.product});

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  String selectedSize = 'M'; // Default Size
  String selectedTopping = 'Boba'; // Default Topping
  int quantity = 1;

  @override
  Widget build(BuildContext context) {
    final product = widget.product;
    final double basePrice = double.parse(product['price'].toString());

    return Scaffold(
      backgroundColor: AppColors.background,
      body: CustomScrollView(
        slivers: [
          // 1. Gambar Produk & Tombol Back
          SliverAppBar(
            expandedHeight: 350,
            pinned: true,
            backgroundColor: AppColors.background,
            leading: IconButton(
              icon: const Icon(Icons.arrow_back, color: AppColors.textMain),
              onPressed: () => context.pop(),
            ),
            flexibleSpace: FlexibleSpaceBar(
              background: CachedNetworkImage(
                imageUrl: product['imageUrl'] ?? '',
                fit: BoxFit.cover,
              ),
            ),
          ),
          
          // 2. Konten Detail
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    product['name'] ?? 'Nama Produk',
                    style: GoogleFonts.outfit(fontSize: 28, fontWeight: FontWeight.bold, color: AppColors.textMain),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    product['description'] ?? 'Deskripsi produk',
                    style: GoogleFonts.poppins(fontSize: 14, color: AppColors.textSecondary),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Rp ${basePrice.toStringAsFixed(0)}',
                    style: GoogleFonts.poppins(fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary),
                  ),
                  const SizedBox(height: 32),

                  // Pilihan Ukuran (Size)
                  Text('Ukuran', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.textMain)),
                  const SizedBox(height: 12),
                  Row(
                    children: ['S', 'M', 'L'].map((size) {
                      bool isSelected = selectedSize == size;
                      return GestureDetector(
                        onTap: () => setState(() => selectedSize = size),
                        child: Container(
                          margin: const EdgeInsets.only(right: 16),
                          width: 50, height: 50,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: isSelected ? AppColors.primary : AppColors.card,
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.border),
                          ),
                          child: Text(size, style: GoogleFonts.poppins(
                            color: isSelected ? Colors.white : AppColors.textMain,
                            fontWeight: FontWeight.bold,
                          )),
                        ),
                      );
                    }).toList(),
                  ),
                  const SizedBox(height: 24),

                  // Pilihan Topping
                  Text('Topping', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: AppColors.textMain)),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 12,
                    children: ['Boba', 'Jelly', 'Pudding'].map((topping) {
                      bool isSelected = selectedTopping == topping;
                      return ChoiceChip(
                        label: Text(topping),
                        selected: isSelected,
                        onSelected: (val) => setState(() => selectedTopping = topping),
                        selectedColor: AppColors.primary.withOpacity(0.2),
                        labelStyle: GoogleFonts.poppins(
                          color: isSelected ? AppColors.primary : AppColors.textSecondary,
                          fontWeight: FontWeight.w600,
                        ),
                      );
                    }).toList(),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
      
      // 3. Bottom Bar (Quantity & Add to Cart)
      bottomNavigationBar: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: AppColors.card,
          borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, -5))],
        ),
        child: Row(
          children: [
            // Quantity Control
            Container(
              decoration: BoxDecoration(color: AppColors.background, borderRadius: BorderRadius.circular(30)),
              child: Row(
                children: [
                  IconButton(icon: const Icon(Icons.remove), onPressed: () {
                    if (quantity > 1) setState(() => quantity--);
                  }),
                  Text('$quantity', style: GoogleFonts.poppins(fontWeight: FontWeight.bold)),
                  IconButton(icon: const Icon(Icons.add), onPressed: () => setState(() => quantity++)),
                ],
              ),
            ),
            const SizedBox(width: 16),
            
            // Tombol Tambah ke Keranjang
            Expanded(
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                ),
                onPressed: () {
                  ref.read(cartProvider.notifier).addToCart(CartItem(
                    productId: product['id'],
                    name: product['name'],
                    price: basePrice,
                    imageUrl: product['imageUrl'],
                    size: selectedSize,
                    topping: selectedTopping,
                    quantity: quantity,
                  ));
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Berhasil ditambahkan ke keranjang!'), backgroundColor: AppColors.primary),
                  );
                },
                icon: const Icon(Icons.shopping_cart, color: Colors.white),
                label: Text('Tambah ke Keranjang', style: GoogleFonts.poppins(fontWeight: FontWeight.bold, color: Colors.white)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}