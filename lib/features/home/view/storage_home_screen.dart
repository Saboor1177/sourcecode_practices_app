import 'package:flutter/material.dart';

import '../../../core/storage/storage_service.dart';


class StorageHomeScreen extends StatefulWidget {
  const StorageHomeScreen({super.key});

  @override
  State<StorageHomeScreen> createState() => _StorageHomeScreenState();
}

class _StorageHomeScreenState extends State<StorageHomeScreen> {
  String? sharedPrefsName;
  int sharedPrefsAge = 0;

  String? getStorageName;
  String? secureStorageName;
  String? hiveName;

  @override
  void initState() {
    super.initState();
    print("StorageHomeScreen: initState called");
    _loadAllUserData();
  }

  Future<void> _loadAllUserData() async {
    print("StorageHomeScreen: Loading all user data from various storages...");

    final userData = await StorageService.getUserFromSharedPrefs();
    sharedPrefsName = userData['name'] ?? "unknown";
    sharedPrefsAge = userData['age'] ?? 0;

    getStorageName = await StorageService.getFromGetStorage();
    secureStorageName = await StorageService.getFromSecureStorage();
    hiveName = await StorageService.getFromHive();

    print(
      "StorageHomeScreen: Data loaded - "
          "SP: $sharedPrefsName, "
          "Get: $getStorageName, "
          "Secure: $secureStorageName, "
          "Hive: $hiveName",
    );

    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Multi-Storage Home"),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "User Data from Different Storages:",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            _buildDataCard(
              title: "Shared Preferences",
              name: sharedPrefsName,
              extra: "Age: $sharedPrefsAge",
              color: Colors.blue.shade50,
            ),
            _buildDataCard(
              title: "GetStorage",
              name: getStorageName,
              color: Colors.green.shade50,
            ),
            _buildDataCard(
              title: "Flutter Secure Storage",
              name: secureStorageName,
              color: Colors.orange.shade50,
            ),
            _buildDataCard(
              title: "Hive Storage",
              name: hiveName,
              color: Colors.purple.shade50,
            ),
            const SizedBox(height: 30),
            Center(
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.redAccent,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 40,
                    vertical: 15,
                  ),
                ),
                onPressed: () async {
                  print(
                    "StorageHomeScreen: Logout clicked, clearing all storage and navigating to Login",
                  );
                  await StorageService.clearAllStorage();
                  if (mounted) {
                    Navigator.pushNamedAndRemoveUntil(
                      context,
                      '/login',
                      (route) => false,
                    );
                  }
                },
                child: const Text("Logout (Clear All Storage)"),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDataCard({
    String? title,
    String? name,
    String? extra,
    Color? color,
  }) {
    return Card(
      color: color,
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title!, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Name: ${name ?? 'Not Set'}"),
            if (extra != null) Text(extra),
          ],
        ),
      ),
    );
  }
}
