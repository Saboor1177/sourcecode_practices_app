import 'package:flutter/material.dart';
import 'package:practices_app/core/constants/app_assets.dart';
import 'package:practices_app/core/constants/app_colors.dart';
import 'package:practices_app/core/constants/app_strings.dart';
import '../../../core/constants/app_sizes.dart';
import '../../../core/widgets/custom_btn.dart';
import '../../home/model/onboarding_model.dart';
import '../../home/view/home_screen.dart';

class OneOnboardingScreen extends StatefulWidget {
  const OneOnboardingScreen({super.key});

  @override
  State<OneOnboardingScreen> createState() => _OneOnboardingScreenState();
}

class _OneOnboardingScreenState extends State<OneOnboardingScreen> {
  final PageController _pageController = PageController();
  int _currentPage = 0;

  final List<OnboardingModel> _onboardingData = [
    OnboardingModel(
        image: AppAssets.yourFav,
        text: AppStrings.textCommentsOne
    ),
    OnboardingModel(
      image: AppAssets.checkOut,
      text: AppStrings.textCommentsTwo,
    ),
    OnboardingModel(
      image: AppAssets.fastDelivery,
      text: AppStrings.textCommentsThree,
    ),
  ];

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final isSmallScreen = size.width < 600;

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: AppColors.textWhite.withValues(alpha: 0.4),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          // title: const Text(
          //   AppStrings.onboarding,
          //   style: TextStyle(
          //     color: Colors.black,
          //     fontWeight: FontWeight.bold,
          //     fontSize: AppSizes.text30,
          //   ),
          // ),
          backgroundColor: Colors.white.withValues(alpha: 0.2),
          centerTitle: true,
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(
                  context,
                ).pushNamedAndRemoveUntil('/login', (route) => false);
              },
              child: const Text("SKIP", style: TextStyle(color: Colors.white)),
            ),
          ],
        ),
        body: SafeArea(
          child: Column(
            children: [
              Expanded(
                child: PageView.builder(
                  controller: _pageController,
                  itemCount: _onboardingData.length,
                  onPageChanged: (index) {
                    setState(() {
                      _currentPage = index;
                    });
                  },

                  itemBuilder: (context, index) {
                    final item = _onboardingData[index];
                    return SingleChildScrollView(
                      child: Column(
                        children: [
                          SizedBox(height: size.height * 0.12),
                          Image.asset(
                            item.image,
                            width: isSmallScreen ? size.width * 0.7 : 400,
                            height: isSmallScreen ? size.height * 0.4 : 600,
                            fit: BoxFit.contain,
                          ),
                          SizedBox(height: size.height * 0.04),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: size.width * 0.1,
                            ),
                            child: SizedBox(
                              child: Text(
                                item.text,
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: AppSizes.text16,
                                  color: Colors.black87,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),

              // Row(
              //   mainAxisAlignment: MainAxisAlignment.center,
              //   children: List.generate(
              //     _onboardingData.length,
              //     (index) => AnimatedContainer(
              //       duration: const Duration(milliseconds: 250),
              //       margin: EdgeInsets.symmetric(horizontal: size.width * 0.01),
              //       height: size.height * 0.01,
              //       width: _currentPage == index ? 8 : 90,
              //       decoration: BoxDecoration(
              //         color: _currentPage == index
              //             ? Colors.blue
              //             : Colors.grey.shade400,
              //         borderRadius: BorderRadius.circular(4),
              //       ),
              //     ),
              //   ),
              // ),

              SizedBox(height: size.height * 0.03),

              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: size.width * 0.036,
                  vertical: size.height * 0.039,
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    // _currentPage > 0
                    //     ? ElevatedButton(
                    //         onPressed: () {
                    //           _pageController.previousPage(
                    //             duration: const Duration(milliseconds: 300),
                    //             curve: Curves.easeInOut,
                    //           );
                    //         },
                    //         child: const Icon(
                    //           Icons.arrow_back,
                    //           color: Colors.green,
                    //         ),
                    //       )
                    //     : const SizedBox(
                    //         width: 60,
                    //       ),
                    ElevatedButton(
                      onPressed: () {
                        if (_currentPage < _onboardingData.length - 1) {
                          _pageController.nextPage(
                            duration: const Duration(milliseconds: 300),
                            curve: Curves.easeInOut,
                          );
                        } else {
                          Navigator.of(
                            context,
                          ).pushNamedAndRemoveUntil('/login', (route) => false);
                        }
                      },
                      style: ElevatedButton.styleFrom(
                        // shape: const CircleBorder(),
                        padding: const EdgeInsets.all(16),
                        backgroundColor: AppColors.primary,
                      ),
                      child: Icon(
                        _currentPage == _onboardingData.length - 1
                            ? Icons.done
                            : Icons.arrow_forward,
                        color: Colors.white,
                        size: 30,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
