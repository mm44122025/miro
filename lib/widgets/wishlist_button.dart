import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/product.dart';
import '../services/firestore_service.dart';

class WishlistButton extends StatelessWidget {
  final Product product;
  final double size;

  const WishlistButton({super.key, required this.product, this.size = 24});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<bool>(
      stream: FirestoreService().isWishlisted(product.id),
      builder: (context, snap) {
        final isWishlisted = snap.data ?? false;
        return GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: () async {
            try {
              await FirestoreService().toggleWishlist(
                product.id,
                product.name,
                product.price,
                product.imageAsset,
              );
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    isWishlisted
                        ? 'REMOVED FROM WISHLIST'
                        : 'ADDED TO WISHLIST',
                    style: GoogleFonts.orbitron(fontSize: 12),
                  ),
                  backgroundColor: const Color(0xFFFF3B30),
                  duration: const Duration(seconds: 1),
                ),
              );
            } catch (e) {
              if (!context.mounted) return;
              String message = 'PLEASE LOGIN TO SAVE PRODUCTS';
              if (e.toString().contains('permission-denied')) {
                message = 'PERMISSION DENIED. CHECK FIRESTORE RULES.';
              }
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    message,
                    style: GoogleFonts.orbitron(fontSize: 12),
                  ),
                  backgroundColor: Colors.amber[800],
                ),
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(8.0), // Hits area enlargement
            child: Container(
              padding: const EdgeInsets.all(6),
              decoration: BoxDecoration(
                color: isWishlisted
                    ? const Color(0xFFFF3B30)
                    : Colors.black.withValues(alpha: 0.5),
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white.withValues(alpha: 0.2),
                  width: 1,
                ),
              ),
              child: Icon(
                isWishlisted ? Icons.favorite : Icons.favorite_border,
                color: Colors.white,
                size: size * 0.7,
              ),
            ),
          ),
        );
      },
    );
  }
}
