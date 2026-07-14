import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_assets.dart';
import 'package:practices_app/core/constants/app_colors.dart';
import 'package:practices_app/core/constants/app_strings.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../home/view/home_screen.dart';
import 'onboarding_screen_two.dart';

class OneOnboardingScreen extends StatefulWidget {
  const OneOnboardingScreen({super.key});

  @override
  State<OneOnboardingScreen> createState() => _OneOnboardingScreenState();
}

class _OneOnboardingScreenState extends State<OneOnboardingScreen> {
  late final mediaQuery = MediaQuery.of(context).size;

  late final double pixel = mediaQuery.width < 600
      ? 340
      : mediaQuery.width < 1200
      ? 450
      : 560;

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      child: Scaffold(
        appBar: AppBar(
          automaticallyImplyActions: false,
          automaticallyImplyLeading: false,
          title: Text(
            AppStrings.onboarding,
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.blue,
          centerTitle: true,
          actions: [
            IconButton(
              icon: const Icon(Icons.skip_next, size: 30),
              color: Colors.white,
              tooltip: 'Skip',
              onPressed: () {
                Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (context) {
                      return HomeScreen();
                    },
                  ),
                );
              },
            ),
          ],
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(
            vertical: pixel * 0.01,
            horizontal: pixel * 0.05,
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.end,
            // crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Image.asset(
                AppAssets.cottonShirt,
                // height: mediaQuery.height*0.76,
                width: pixel * 0.7,
              ),
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: pixel * 0.02,
                  horizontal: pixel * 0.05,
                ),
                child: Text(AppStrings.textCommentsOne),
              ),

              Flexible(
                child: Padding(
                  padding: EdgeInsets.symmetric(
                    vertical: pixel * 0.02,
                    horizontal: pixel * 0.05,
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Align(
                        // alignment: Alignment.bottomRight,
                        child: CustomBtn(
                          text: AppStrings.btnNext,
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
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
