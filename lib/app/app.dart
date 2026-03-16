import 'package:flutter/material.dart';
import '../../features/vault/vault_page.dart';

class PasswordManagerApp extends StatelessWidget {
  const PasswordManagerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Password Manager',
      theme: ThemeData.dark(),
      home: const VaultPage(),
    );
  }
}