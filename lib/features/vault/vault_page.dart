import 'package:android_pm/services/platform_bridge.dart';
import 'package:flutter/material.dart';

class VaultPage extends StatelessWidget {
  const VaultPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Vault"),
      ),
      body: const Center(
        child: Text("No passwords yet"),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          PlatformBridge.openAutofillSettings();
        },
        child: const Icon(Icons.settings),
      ),
    );
  }
}