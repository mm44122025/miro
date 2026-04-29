import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:provider/provider.dart';
import 'models/cart_provider.dart';
import 'services/firestore_service.dart';
import 'orders_page.dart';
import 'wishlist_page.dart';
import 'main.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              children: [
                // Header
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    IconButton(
                      icon: const Icon(
                        Icons.arrow_back_ios,
                        color: Colors.white,
                      ),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'PROFILE',
                      style: GoogleFonts.orbitron(
                        color: Theme.of(context).textTheme.titleLarge?.color,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.edit, color: Color(0xFFFF3B30)),
                      onPressed: () {},
                    ),
                  ],
                ).animate().fadeIn().slideX(),

                const SizedBox(height: 30),

                // Profile Picture
                Container(
                  padding: const EdgeInsets.all(4),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: const Color(0xFFFF3B30),
                      width: 3,
                    ),
                  ),
                  child: CircleAvatar(
                    radius: 60,
                    backgroundColor: Theme.of(context).colorScheme.surface,
                    child: Icon(Icons.person, size: 60, color: Theme.of(context).textTheme.titleLarge?.color),
                  ),
                ).animate().scale(delay: 200.ms),

                const SizedBox(height: 20),

                Text(
                  FirebaseAuth.instance.currentUser?.email
                          ?.split('@')[0]
                          .toUpperCase() ??
                      'DRIVER',
                  style: GoogleFonts.orbitron(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ).animate().fadeIn(delay: 300.ms),

                Text(
                  FirebaseAuth.instance.currentUser?.email ??
                      'driver@autocar.com',
                  style: GoogleFonts.montserrat(
                    color: Colors.grey[500],
                    fontSize: 14,
                  ),
                ).animate().fadeIn(delay: 400.ms),

                const SizedBox(height: 40),

                // Stats
                Consumer<CartProvider>(
                  builder: (context, cart, child) {
                    return StreamBuilder<int>(
                      stream: FirestoreService().getOrdersCount(),
                      builder: (context, orderSnap) {
                        return StreamBuilder<int>(
                          stream: FirestoreService().getWishlistCount(),
                          builder: (context, wishSnap) {
                            return Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children: [
                                _buildStatCard(context, 'IN CART', '${cart.itemCount}'),
                                _buildStatCard(
                                  context,
                                  'ORDERS',
                                  '${orderSnap.data ?? 0}',
                                ),
                                _buildStatCard(
                                  context,
                                  'WISHLIST',
                                  '${wishSnap.data ?? 0}',
                                ),
                              ],
                            ).animate().fadeIn(delay: 500.ms);
                          },
                        );
                      },
                    );
                  },
                ),

                const SizedBox(height: 30),

                // Menu Items
                _buildMenuItem(context, Icons.shopping_bag_outlined, 'My Orders', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const OrdersPage()),
                  );
                }),
                _buildMenuItem(context, Icons.favorite_border, 'Wishlist', () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const WishlistPage()),
                  );
                }),
                _buildMenuItem(context, Icons.location_on_outlined, 'Addresses', () {
                  _showComingSoon(context);
                }),
                _buildMenuItem(context, Icons.payment, 'Payment Methods', () {
                  _showComingSoon(context);
                }),
                _buildMenuItem(context, Icons.help_outline, 'Help & Support', () {
                  _showComingSoon(context);
                }),
                _buildMenuItem(context, Icons.logout, 'Logout', () async {
                  await FirebaseAuth.instance.signOut();
                  if (!context.mounted) return;
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const LoginPage()),
                    (route) => false,
                  );
                }, isDestructive: true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('COMING SOON', style: GoogleFonts.orbitron()),
        backgroundColor: const Color(0xFFFF3B30),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Widget _buildStatCard(BuildContext context, String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.1)),
      ),
      child: Column(
        children: [
          Text(
            value,
            style: GoogleFonts.orbitron(
              color: const Color(0xFFFF3B30),
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: GoogleFonts.montserrat(
              color: Colors.grey[600],
              fontSize: 10,
              letterSpacing: 1,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMenuItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Theme.of(context).dividerColor.withValues(alpha: 0.1)),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? Colors.red[400] : const Color(0xFFFF3B30),
        ),
        title: Text(
          title,
          style: GoogleFonts.montserrat(
            color: isDestructive ? Colors.red[400] : Theme.of(context).textTheme.bodyLarge?.color,
            fontWeight: FontWeight.w500,
          ),
        ),
        trailing: Icon(
          Icons.arrow_forward_ios,
          color: Colors.grey[600],
          size: 16,
        ),
        onTap: onTap,
      ),
    );
  }
}
