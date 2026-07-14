import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_assets.dart';
import 'package:practices_app/core/constants/app_strings.dart';

import '../../../core/widgets/custom_btn.dart';
import 'onboarding_screen_two.dart';

class ThreeOnboardingScreen extends StatefulWidget {
  const ThreeOnboardingScreen({super.key});

  @override
  State<ThreeOnboardingScreen> createState() => _ThreeOnboardingScreenState();
}

class _ThreeOnboardingScreenState extends State<ThreeOnboardingScreen> {
  late final double widthPixel = mediaQuery.width < 600
      ? 200
      : mediaQuery.width < 1200
      ? 220
      : 300;

  late final double heightPixel = mediaQuery.height < 600
      ? 200
      : mediaQuery.height < 900
      ? 280
      : 350;

  late final mediaQuery = MediaQuery.of(context).size;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(AppStrings.onboarding, style: TextStyle(color: Colors.white)),
        backgroundColor: Colors.blue,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.skip_next, size: 30),
            color: Colors.white,
            tooltip: 'Skip',
            onPressed: () {
              Navigator.of(context).pushNamedAndRemoveUntil(
                '/home',
                    (route) => false,
              );
            }


          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          vertical: heightPixel * 0.01,
          horizontal: widthPixel * 0.05,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Image.asset(
              AppAssets.slimFit,
              height: mediaQuery.height*0.5,
              width: widthPixel * 0.7,
            ),
            Padding(
              padding: EdgeInsets.symmetric(
                vertical: heightPixel * 0.01,
                horizontal: widthPixel * 0.05,
              ),
              child: Text(
                AppStrings.textCommentsThree
              ),
            ),
            Flexible(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Align(
                    child: CustomBtn(
                      text: AppStrings.btnPrevious,
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (context) {
                              return TwoOnboardingScreen();
                            },
                          ),
                        );
                      },
                    ),
                  ),
                  Align(
                    child: CustomBtn(
                      text: AppStrings.btnNext,
                      onPressed: () {
                        Navigator.of(context).pushNamedAndRemoveUntil(
                          '/home',
                              (route) => false,
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
