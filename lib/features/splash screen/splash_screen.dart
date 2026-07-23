import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_strings.dart';

import '../../core/constants/app_colors.dart';
import '../onboarding/view/onboarding_screen_one.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}


class _SplashScreenState extends State<SplashScreen> {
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
              duration: Duration(seconds: 2),
              onEnd: (){
                Navigator.of(context).push(MaterialPageRoute(builder: (context){
                  return OneOnboardingScreen();
                }));
              },
              builder: (BuildContext context, scale, child) {
                return Transform.scale(scale: scale, child: child);
              },
              child: Text(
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
