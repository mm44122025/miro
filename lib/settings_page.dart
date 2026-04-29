
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:provider/provider.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'models/theme_provider.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;
  bool _biometricsEnabled = false;

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeProvider>(context);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          'SETTINGS',
          style: GoogleFonts.orbitron(
            color: theme.textTheme.titleLarge?.color ?? Colors.white,
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back_ios, color: theme.iconTheme.color ?? Colors.white),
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
            themeProvider.isDarkMode,
            (value) => themeProvider.toggleTheme(value),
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
            () => _showChangePasswordDialog(context),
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
            () => _showContentDialog(
              context,
              'TERMS & CONDITIONS',
              'By using Auto Car Premium, you agree to our service terms. We provide high-quality parts with a standard 1-year warranty on all major components. Misuse of products or racing modifications may void some warranties.',
            ),
          ),

          _buildTile(
            'Privacy Policy',
            'Read our privacy policy',
            Icons.privacy_tip_outlined,
            () => _showContentDialog(
              context,
              'PRIVACY POLICY',
              'Your privacy is our priority. We collect only necessary data to process your orders and improve your shopping experience. We never share your personal information with third parties without your explicit consent.',
            ),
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
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.1)),
      ),
      child: Row(
        children: [
          const Icon(Icons.notifications_active, color: Color(0xFFFF3B30)), // Placeholder icon fix
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: GoogleFonts.montserrat(
                    color: theme.textTheme.bodyLarge?.color,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  subtitle,
                  style: GoogleFonts.montserrat(
                    color: theme.textTheme.bodySmall?.color,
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

  void _showChangePasswordDialog(BuildContext context) {
    final theme = Theme.of(context);
    final TextEditingController passwordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.colorScheme.surface,
        title: Text(
          'CHANGE PASSWORD',
          style: GoogleFonts.orbitron(color: Colors.white, fontSize: 16),
        ),
        content: TextField(
          controller: passwordController,
          obscureText: true,
          style: const TextStyle(color: Colors.white),
          decoration: InputDecoration(
            hintText: 'New Password',
            hintStyle: TextStyle(color: Colors.grey[600]),
            enabledBorder: UnderlineInputBorder(
              borderSide: BorderSide(color: Colors.white.withValues(alpha: 0.1)),
            ),
            focusedBorder: const UnderlineInputBorder(
              borderSide: BorderSide(color: Color(0xFFFF3B30)),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text('CANCEL', style: TextStyle(color: Colors.grey[500])),
          ),
          ElevatedButton(
            onPressed: () async {
              try {
                final user = FirebaseAuth.instance.currentUser;
                if (user != null && passwordController.text.isNotEmpty) {
                  await user.updatePassword(passwordController.text.trim());
                  if (!context.mounted) return;
                  Navigator.pop(context);
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('PASSWORD UPDATED', style: GoogleFonts.orbitron()),
                      backgroundColor: const Color(0xFF00E5FF),
                    ),
                  );
                }
              } on FirebaseAuthException catch (e) {
                if (!context.mounted) return;
                ScaffoldMessenger.of(context).showSnackBar(
                  SnackBar(
                    content: Text(e.message ?? 'ERROR UPDATING PASSWORD', style: GoogleFonts.orbitron()),
                    backgroundColor: const Color(0xFFFF3B30),
                  ),
                );
              }
            },
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFFF3B30)),
            child: const Text('UPDATE', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  Widget _buildTile(String title, String subtitle, IconData icon, VoidCallback onTap, {bool showArrow = true}) {
    final theme = Theme.of(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: theme.dividerColor.withValues(alpha: 0.1)),
      ),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFFFF3B30)),
        title: Text(
          title,
          style: GoogleFonts.montserrat(
            color: theme.textTheme.bodyLarge?.color,
            fontWeight: FontWeight.w500,
          ),
        ),
        subtitle: Text(
          subtitle,
          style: GoogleFonts.montserrat(
            color: theme.textTheme.bodySmall?.color,
            fontSize: 12,
          ),
        ),
        trailing: showArrow ? Icon(Icons.arrow_forward_ios, color: theme.textTheme.bodySmall?.color, size: 16) : null,
        onTap: onTap,
      ),
    );
  }

  void _showContentDialog(BuildContext context, String title, String content) {
    final theme = Theme.of(context);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        backgroundColor: theme.scaffoldBackgroundColor,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: Text(
          title,
          style: GoogleFonts.orbitron(
            color: theme.textTheme.titleLarge?.color,
            fontSize: 16,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Text(
          content,
          style: GoogleFonts.montserrat(
            color: theme.textTheme.bodyMedium?.color?.withValues(alpha: 0.7),
            height: 1.6,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('CLOSE', style: TextStyle(color: Color(0xFFFF3B30))),
          ),
        ],
      ),
    );
  }
}
