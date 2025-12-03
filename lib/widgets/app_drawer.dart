import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../settings_page.dart';
import '../profile_page.dart';
import '../cart_page.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: const Color(0xFF050505),
      child: SafeArea(
        child: Column(
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    const Color(0xFFFF3B30).withValues(alpha: 0.1),
                    Colors.transparent,
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: const Color(0xFFFF3B30), width: 2),
                    ),
                    child: const CircleAvatar(
                      radius: 40,
                      backgroundColor: Color(0xFF1E1E1E),
                      child: Icon(Icons.person, size: 40, color: Colors.white),
                    ),
                  ).animate().scale(),
                  const SizedBox(height: 16),
                  Text(
                    'JOHN DRIVER',
                    style: GoogleFonts.orbitron(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  Text(
                    'Premium Member',
                    style: GoogleFonts.montserrat(
                      color: const Color(0xFF00E5FF),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Menu Items
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                children: [
                  _buildDrawerItem(
                    context,
                    Icons.home,
                    'Home',
                    () => Navigator.pop(context),
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.shopping_cart_outlined,
                    'Shopping Cart',
                    () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const CartPage()));
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.person_outline,
                    'My Profile',
                    () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const ProfilePage()));
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.favorite_border,
                    'Wishlist',
                    () => Navigator.pop(context),
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.shopping_bag_outlined,
                    'My Orders',
                    () => Navigator.pop(context),
                  ),
                  const Divider(color: Colors.grey, height: 32),
                  _buildDrawerItem(
                    context,
                    Icons.settings_outlined,
                    'Settings',
                    () {
                      Navigator.pop(context);
                      Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsPage()));
                    },
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.help_outline,
                    'Help & Support',
                    () => Navigator.pop(context),
                  ),
                  _buildDrawerItem(
                    context,
                    Icons.info_outline,
                    'About',
                    () => Navigator.pop(context),
                  ),
                ],
              ),
            ),

            // Footer
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  const Divider(color: Colors.grey),
                  const SizedBox(height: 16),
                  _buildDrawerItem(
                    context,
                    Icons.logout,
                    'Logout',
                    () {},
                    isDestructive: true,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'AUTO CAR v1.0.0',
                    style: GoogleFonts.montserrat(
                      color: Colors.grey[700],
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDrawerItem(
    BuildContext context,
    IconData icon,
    String title,
    VoidCallback onTap, {
    bool isDestructive = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? Colors.red[400] : const Color(0xFFFF3B30),
          size: 22,
        ),
        title: Text(
          title,
          style: GoogleFonts.montserrat(
            color: isDestructive ? Colors.red[400] : Colors.white,
            fontWeight: FontWeight.w500,
            fontSize: 14,
          ),
        ),
        onTap: onTap,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
        ),
        hoverColor: Colors.white.withValues(alpha: 0.05),
      ),
    );
  }
}
