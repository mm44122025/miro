
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),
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
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    Text(
                      'PROFILE',
                      style: GoogleFonts.orbitron(
                        color: Colors.white,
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
                    border: Border.all(color: const Color(0xFFFF3B30), width: 3),
                  ),
                  child: const CircleAvatar(
                    radius: 60,
                    backgroundColor: Color(0xFF1E1E1E),
                    child: Icon(Icons.person, size: 60, color: Colors.white),
                  ),
                ).animate().scale(delay: 200.ms),

                const SizedBox(height: 20),

                Text(
                  'JOHN DRIVER',
                  style: GoogleFonts.orbitron(
                    color: Colors.white,
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    letterSpacing: 2,
                  ),
                ).animate().fadeIn(delay: 300.ms),

                Text(
                  'john.driver@autocar.com',
                  style: GoogleFonts.montserrat(
                    color: Colors.grey[500],
                    fontSize: 14,
                  ),
                ).animate().fadeIn(delay: 400.ms),

                const SizedBox(height: 40),

                // Stats
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildStatCard('ORDERS', '12'),
                    _buildStatCard('WISHLIST', '8'),
                    _buildStatCard('REVIEWS', '5'),
                  ],
                ).animate().fadeIn(delay: 500.ms),

                const SizedBox(height: 30),

                // Menu Items
                _buildMenuItem(Icons.shopping_bag_outlined, 'My Orders', () {}),
                _buildMenuItem(Icons.favorite_border, 'Wishlist', () {}),
                _buildMenuItem(Icons.location_on_outlined, 'Addresses', () {}),
                _buildMenuItem(Icons.payment, 'Payment Methods', () {}),
                _buildMenuItem(Icons.help_outline, 'Help & Support', () {}),
                _buildMenuItem(Icons.logout, 'Logout', () {}, isDestructive: true),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildStatCard(String label, String value) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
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

  Widget _buildMenuItem(IconData icon, String title, VoidCallback onTap, {bool isDestructive = false}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: ListTile(
        leading: Icon(
          icon,
          color: isDestructive ? Colors.red[400] : const Color(0xFFFF3B30),
        ),
        title: Text(
          title,
          style: GoogleFonts.montserrat(
            color: isDestructive ? Colors.red[400] : Colors.white,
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
