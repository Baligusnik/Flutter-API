import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../config/api_config.dart';
import '../services/token_storage.dart';
import '../widgets/space_background.dart';
import 'login_screen.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({
    super.key,
    required this.name,
    required this.email,
    this.autoOpenWebDashboard = false,
  });

  final String name;
  final String email;
  final bool autoOpenWebDashboard;

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  final _tokenStorage = TokenStorage();
  bool _isOpening = false;
  bool _hasAutoOpened = false;

  @override
  void initState() {
    super.initState();
    if (widget.autoOpenWebDashboard) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!_hasAutoOpened) {
          _hasAutoOpened = true;
          _openWebDashboard();
        }
      });
    }
  }

  Future<void> _openWebDashboard() async {
    setState(() => _isOpening = true);

    try {
      final token = await _tokenStorage.getDashboardToken();
      if (token == null || token.isEmpty) {
        _showSnackBar('Token tidak ditemukan. Silakan login ulang.');
        return;
      }

      final uri = ApiConfig.dashboardSsoUri(token);
      final opened = await launchUrl(uri, mode: LaunchMode.externalApplication);

      if (!opened) {
        _showSnackBar('Dashboard web tidak bisa dibuka.');
      }
    } finally {
      if (mounted) {
        setState(() => _isOpening = false);
      }
    }
  }

  Future<void> _logout() async {
    await _tokenStorage.clearSession();

    if (!mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  void _showSnackBar(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;

    return Scaffold(
      body: SpaceBackground(
        child: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(18),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                  child: Container(
                    width: width > 460 ? 420 : double.infinity,
                    padding: const EdgeInsets.all(24),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(30),
                      border: Border.all(
                          color: Colors.white.withValues(alpha: 0.22)),
                      boxShadow: [
                        BoxShadow(
                          color:
                              const Color(0xFF22D3EE).withValues(alpha: 0.28),
                          blurRadius: 34,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        const Icon(
                          Icons.dashboard_customize_rounded,
                          size: 62,
                          color: Color(0xFF67E8F9),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Menghubungkan Dashboard',
                          textAlign: TextAlign.center,
                          style: Theme.of(context)
                              .textTheme
                              .headlineSmall
                              ?.copyWith(
                                fontWeight: FontWeight.w900,
                              ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          widget.autoOpenWebDashboard
                              ? 'Login berhasil. Dashboard web dosen akan dibuka otomatis memakai token.'
                              : 'Gunakan tombol di bawah untuk membuka dashboard web dosen memakai token.',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.70),
                          ),
                        ),
                        const SizedBox(height: 22),
                        _InfoTile(
                          icon: Icons.person_rounded,
                          label: 'Nama user',
                          value: widget.name,
                        ),
                        const SizedBox(height: 12),
                        _InfoTile(
                          icon: Icons.email_rounded,
                          label: 'Email user',
                          value: widget.email,
                        ),
                        const SizedBox(height: 24),
                        FilledButton.icon(
                          onPressed: _isOpening ? null : _openWebDashboard,
                          icon: _isOpening
                              ? const SizedBox(
                                  width: 18,
                                  height: 18,
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                    color: Colors.white,
                                  ),
                                )
                              : const Icon(Icons.open_in_browser_rounded),
                          label: const Text('Buka Dashboard Web'),
                          style: FilledButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                        const SizedBox(height: 12),
                        OutlinedButton.icon(
                          onPressed: _logout,
                          icon: const Icon(Icons.logout_rounded),
                          label: const Text('Logout'),
                          style: OutlinedButton.styleFrom(
                            padding: const EdgeInsets.symmetric(vertical: 15),
                            side: BorderSide(
                                color: Colors.white.withValues(alpha: 0.34)),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.09),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
      ),
      child: Row(
        children: [
          Icon(icon, color: const Color(0xFF67E8F9)),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  label,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white.withValues(alpha: 0.62),
                  ),
                ),
                const SizedBox(height: 3),
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
