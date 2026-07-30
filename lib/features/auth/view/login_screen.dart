import 'package:flutter/material.dart';
import '../../../core/storage/storage_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _numController = TextEditingController();

  Future<void> _onLogin() async {
    final name = _nameController.text.trim();
    final numStr = _numController.text.trim();
    final num = int.tryParse(numStr) ?? 0;

    print("LoginScreen: _onLogin clicked with name: $name, age: $num");
    if (name.isNotEmpty) {
      await StorageService.saveToSharedPrefs(name, num);
      await StorageService.saveToGetStorage(name);
      await StorageService.saveToSecureStorage(name);
      await StorageService.saveToHive(name);

      if (mounted) {
        print("LoginScreen: Navigating to Storage Home Screen");
        Navigator.pushReplacementNamed(context, '/storage_home');
      }
    } else {
      print("LoginScreen: Name is empty, skipping login");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Login Screen")),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const SizedBox(height: 50),
            TextField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: "Username",
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _numController,
              decoration: const InputDecoration(
                labelText: "Age",
                border: OutlineInputBorder(),
              ),
              keyboardType: TextInputType.number,
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _onLogin,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text("Login & Save to All Storages"),
            ),
          ],
        ),
      ),
    );
  }
}
