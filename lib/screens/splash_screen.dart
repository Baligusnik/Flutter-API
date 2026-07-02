import 'package:flutter/material.dart';

import '../services/token_storage.dart';
import '../widgets/rocket_animation.dart';
import '../widgets/space_background.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  final _tokenStorage = TokenStorage();

  Future<void> _continueAfterRocket() async {
    final token = await _tokenStorage.getToken();
    final user = await _tokenStorage.getUser();

    if (!mounted) return;

    final target = token == null
        ? const LoginScreen()
        : DashboardScreen(
            name: user['name'] ?? 'User',
            email: user['email'] ?? '-',
          );

    Navigator.of(context).pushReplacement(
      PageRouteBuilder(
        pageBuilder: (_, animation, __) => FadeTransition(
          opacity: animation,
          child: target,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SpaceBackground(
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                RocketAnimation(onCompleted: _continueAfterRocket),
                const SizedBox(height: 24),
                Text(
                  'Laravel API Login',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        letterSpacing: 0.5,
                      ),
                ),
                const SizedBox(height: 8),
                Text(
                  'Meluncur ke dashboard dosen...',
                  style: TextStyle(color: Colors.white.withValues(alpha: 0.72)),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
