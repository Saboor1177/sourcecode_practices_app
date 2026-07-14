import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_assets.dart';
import 'package:practices_app/core/constants/app_strings.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../home/view/home_screen.dart';
import 'onboarding_screen_one.dart';
import 'onboarding_screen_three.dart';

class TwoOnboardingScreen extends StatefulWidget {
  const TwoOnboardingScreen({super.key});

  @override
  State<TwoOnboardingScreen> createState() => _TwoOnboardingScreenState();
}

class _TwoOnboardingScreenState extends State<TwoOnboardingScreen> {
  late final mediaQuery = MediaQuery.of(context).size;

  late final width = mediaQuery.width;

  late final bool isMobile = width < 600;
  late final bool isTab = width >= 600 && width < 1200;
  late final bool isWeb = width >= 1200;

  late final pixel = isMobile
      ? 380
      : isTab
      ? 450
      : 560;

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
          vertical: mediaQuery.height * 0.02,
          horizontal: mediaQuery.width * 0.05,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if (isMobile)
              Image.asset(
                AppAssets.faux,
                // height: mediaQuery.height*0.76,
                width: pixel * 0.7,
              ),
            if (isTab)
              Image.asset(
                AppAssets.faux,
                // height: mediaQuery.height*0.76,
                width: pixel * 0.7,
              ),
            if (isWeb)
              Image.asset(
                AppAssets.faux,
                // height: mediaQuery.height*0.76,
                width: pixel * 0.6,
              ),
            if (isMobile)
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: pixel * 0.02,
                  horizontal: pixel * 0.05,
                ),
                child: Text(
                  AppStrings.textCommentsTwo
                ),
              ),
            if (isTab)
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: pixel * 0.02,
                  horizontal: pixel * 0.05,
                ),
                child: Text(
                    AppStrings.textCommentsTwo
                ),
              ),
            if (isWeb)
              Padding(
                padding: EdgeInsets.symmetric(
                  vertical: pixel * 0.01,
                  horizontal: pixel * 0.09,
                ),
                child: Text(
                    AppStrings.textCommentsTwo
                ),
              ),
            if (isMobile)
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Align(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return OneOnboardingScreen();
                              },
                            ),
                          );
                        },
                        child: Text(
                          AppStrings.btnPrevious,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    Align(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return ThreeOnboardingScreen();
                              },
                            ),
                          );
                        },
                        child: Text(
                         AppStrings.btnNext,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            if (isTab)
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
                                return OneOnboardingScreen();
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
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return ThreeOnboardingScreen();
                              },
                            ),
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ),
            if (isWeb)
              Flexible(
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    Align(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return OneOnboardingScreen();
                              },
                            ),
                          );
                        },
                        child: Text(
                        AppStrings.btnPrevious,
                          style: TextStyle(color: Colors.white),
                        ),
                      ),
                    ),
                    Align(
                      child: ElevatedButton(
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.teal,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) {
                                return ThreeOnboardingScreen();
                              },
                            ),
                          );
                        },
                        child: Text(
                          AppStrings.btnNext,
                          style: TextStyle(color: Colors.white),
                        ),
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
