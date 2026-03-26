import 'package:flutter/material.dart';

import '../services/token_storage.dart';
import 'login_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  Future<void> _logout(BuildContext context) async {
    await TokenStorage().clearTokens();
    if (!context.mounted) return;
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (_) => const LoginScreen()),
      (_) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Manager Home'),
        actions: [
          TextButton(
            onPressed: () => _logout(context),
            child: const Text('Dang xuat'),
          ),
        ],
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(24),
          child: Text(
            'Dang nhap thanh cong bang JWT.\nBan co the tiep tuc mo rong dashboard tai day.',
            textAlign: TextAlign.center,
          ),
        ),
      ),
    );
  }
}
