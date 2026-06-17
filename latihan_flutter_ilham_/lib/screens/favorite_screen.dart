import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../providers/cart_provider.dart';
import '../models/product.dart';

class FavoriteScreen extends StatelessWidget {
  const FavoriteScreen({super.key});

  String _formatPrice(double price) =>
      'Rp ${price.toStringAsFixed(0).replaceAllMapped(RegExp(r'(\d)(?=(\d{3})+$)'), (m) => '${m[1]}.')}';

  @override
  Widget build(BuildContext context) {
    final favorites = context.watch<FavoriteProvider>().favorites;
    final cart = context.watch<CartProvider>();
    final favoriteProducts = dummyProducts.where((product) => favorites.contains(product.id)).toList();

    return Scaffold(
      appBar: AppBar(title: const Text('Favorit', style: TextStyle(fontWeight: FontWeight.bold))),
      body: favoriteProducts.isEmpty
          ? const Center(
              child: Text('Belum ada produk favorit', style: TextStyle(fontSize: 16, color: Colors.grey)),
            )
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: favoriteProducts.length,
              separatorBuilder: (_, __) => const SizedBox(height: 12),
              itemBuilder: (context, index) {
                final product = favoriteProducts[index];
                final inCart = cart.isInCart(product.id);
                return Card(
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Row(
                      children: [
                        CircleAvatar(
                          radius: 28,
                          backgroundColor: Theme.of(context).colorScheme.primary.withAlpha(38),
                          child: Text(product.emoji, style: const TextStyle(fontSize: 28)),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(product.name, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                              const SizedBox(height: 4),
                              Text(_formatPrice(product.price), style: TextStyle(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w700)),
                              const SizedBox(height: 8),
                              Text(product.category, style: const TextStyle(color: Colors.grey)),
                            ],
                          ),
                        ),
                        SizedBox(
                          width: 110,
                          child: ElevatedButton(
                            onPressed: inCart ? null : () => cart.addItem(product),
                            child: Text(inCart ? 'Di Keranjang' : 'Tambah'),
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
    );
  }
}