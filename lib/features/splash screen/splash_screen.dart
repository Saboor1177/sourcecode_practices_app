import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_strings.dart';
import '../../core/storage/storage_service.dart';
import '../../core/constants/app_colors.dart';
import '../auth/view/login_screen.dart';
import '../onboarding/view/onboarding_screen_one.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    print("SplashScreen: Animation started");
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.textWhite.withValues(alpha: 0.4),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TweenAnimationBuilder(
              tween: Tween(begin: 0.6, end: 1.1),
              duration: const Duration(seconds: 2),
              onEnd: () async {
                print("SplashScreen: Animation completed, checking storage...");

                final spUser = await StorageService.getUserFromSharedPrefs();

                final getStorageUser = await StorageService.getFromGetStorage();
                final secureStorageUser = await StorageService.getFromSecureStorage();

                final hiveUser = await StorageService.getFromHive();

                if (mounted) {
                  if (
                  spUser['name'] != null ||
                      getStorageUser != null
                  ||
                      secureStorageUser != null ||
                      hiveUser != null
                  )
                  {
                    
                   
                    Navigator.pushReplacementNamed(context, '/storage_home');
                  } else {
                    print("SplashScreen: No user found in storage");
                    Navigator.pushReplacementNamed(context, '/login');
                  }
                }
              },
              builder: (BuildContext context, scale, child) {
                return Transform.scale(scale: scale, child: child);
              },
              child: const Text(
                AppStrings.welcome,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 25,
                  color: Colors.red,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
