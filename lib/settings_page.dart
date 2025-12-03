
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _darkModeEnabled = true;
  bool _biometricsEnabled = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF050505),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'SETTINGS',
          style: GoogleFonts.orbitron(
            color: Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.white),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(
            'GENERAL',
            style: GoogleFonts.orbitron(
              color: Colors.grey[600],
              fontSize: 12,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(),
          const SizedBox(height: 16),
          
          _buildSwitchTile(
            'Notifications',
            'Receive push notifications',
            Icons.notifications_outlined,
            _notificationsEnabled,
            (value) => setState(() => _notificationsEnabled = value),
          ),
          
          _buildSwitchTile(
            'Dark Mode',
            'Use dark theme',
            Icons.dark_mode_outlined,
            _darkModeEnabled,
            (value) => setState(() => _darkModeEnabled = value),
          ),

          const SizedBox(height: 30),

          Text(
            'SECURITY',
            style: GoogleFonts.orbitron(
              color: Colors.grey[600],
              fontSize: 12,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(delay: 200.ms),
          const SizedBox(height: 16),

          _buildSwitchTile(
            'Biometric Login',
            'Use fingerprint/face ID',
            Icons.fingerprint,
            _biometricsEnabled,
            (value) => setState(() => _biometricsEnabled = value),
          ),

          _buildTile(
            'Change Password',
            'Update your password',
            Icons.lock_outline,
            () {},
          ),

          const SizedBox(height: 30),

          Text(
            'ABOUT',
            style: GoogleFonts.orbitron(
              color: Colors.grey[600],
              fontSize: 12,
              letterSpacing: 2,
            ),
          ).animate().fadeIn(delay: 400.ms),
          const SizedBox(height: 16),

          _buildTile(
            'Terms & Conditions',
            'Read our terms',
            Icons.description_outlined,
            () {},
          ),

          _buildTile(
            'Privacy Policy',
            'Read our privacy policy',
            Icons.privacy_tip_outlined,
            () {},
          ),

          _buildTile(
            'App Version',
            'v1.0.0',
            Icons.info_outline,
            () {},
            showArrow: false,
          ),
        ],
      ),
    );
  }

  Widget _buildSwitchTile(String title, String subtitle, IconData icon, bool value, Function(bool) onChanged) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFFFF3B30)),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.montserrat(
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.montserrat(
                    color: Colors.grey[600],
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: const Color(0xFFFF3B30),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(String title, String subtitle, IconData icon, VoidCallback onTap, {bool showArrow = true}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: const Color(0xFF1E1E1E),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withValues(alpha: 0.05)),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFFF3B30)),
        title: Text(
          title,
          style: GoogleFonts.montserrat(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.montserrat(
            color: Colors.grey[600],
            fontSize: 12,
          ),
        ),
        trailing: showArrow ? Icon(Icons.arrow_forward_ios, color: Colors.grey[600], size: 16) : null,
        onTap: onTap,
      ),
    );
  }
}
