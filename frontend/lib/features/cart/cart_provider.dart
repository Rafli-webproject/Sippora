import 'package:flutter_riverpod/flutter_riverpod.dart';

class CartItem {
  final int productId;
  final String name;
  final double price;
  final String imageUrl;
  final String size;
  final String topping;
  int quantity;

  CartItem({
    required this.productId,
    required this.name,
    required this.price,
    required this.imageUrl,
    required this.size,
    required this.topping,
    this.quantity = 1,
  });
}

class CartNotifier extends StateNotifier<List<CartItem>> {
  CartNotifier() : super([]);

  void addToCart(CartItem item) {
    // Cek apakah item dengan size & topping yang sama sudah ada
    final index = state.indexWhere((element) => 
      element.productId == item.productId && 
      element.size == item.size && 
      element.topping == item.topping
    );

    if (index != -1) {
      // Jika ada, tambah quantity-nya
      state[index].quantity += item.quantity;
      state = [...state]; // Trigger rebuild
    } else {
      // Jika belum ada, masukkan sebagai item baru
      state = [...state, item];
    }
  }

  void removeFromCart(int index) {
    state = List.from(state)..removeAt(index);
  }

  double get totalPrice {
    return state.fold(0, (sum, item) => sum + (item.price * item.quantity));
  }
}

final cartProvider = StateNotifierProvider<CartNotifier, List<CartItem>>((ref) => CartNotifier());