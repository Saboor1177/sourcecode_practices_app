// import 'package:flutter/material.dart';
// import 'package:practices_app/core/constants/app_assets.dart';
// import 'package:practices_app/core/constants/app_strings.dart';
// import '../../../core/widgets/custom_btn.dart';
// import '../../home/view/home_screen.dart';
// import 'onboarding_screen_two.dart';
//
// class ThreeOnboardingScreen extends StatefulWidget {
//   const ThreeOnboardingScreen({super.key});
//
//   @override
//   State<ThreeOnboardingScreen> createState() => _ThreeOnboardingScreenState();
// }
//
// class _ThreeOnboardingScreenState extends State<ThreeOnboardingScreen> {
//   @override
//   Widget build(BuildContext context) {
//     final size = MediaQuery.of(context).size;
//     final isSmallScreen = size.width < 600;
//
//     return Scaffold(
//       appBar: AppBar(
//         automaticallyImplyLeading: false,
//         title: const Text(
//           AppStrings.onboarding,
//           style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
//         ),
//         backgroundColor: Colors.blue,
//         centerTitle: true,
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                      SizedBox(height: size.width*0.18),
//                     Image.asset(
//                       AppAssets.fastDelivery,
//                       width: isSmallScreen ? size.width * 0.7 : 400,
//                       height: isSmallScreen ? size.height * 0.7 : 300,
//                       fit: BoxFit.contain,
//                     ),
//                     //  SizedBox(height: size.width*0.08),
//                     // Padding(
//                     //   padding: const EdgeInsets.symmetric(horizontal: 30),
//                     //   child: Text(
//                     //     AppStrings.textCommentsThree,
//                     //     textAlign: TextAlign.center,
//                     //     style: const TextStyle(
//                     //       fontSize: 16,
//                     //       color: Colors.black87,
//                     //       height: 1.5,
//                     //     ),
//                     //   ),
//                     // ),
//                   ],
//                 ),
//               ),
//             ),
//             // Buttons at the bottom - FIXED POSITION
//             Padding(
//               padding:  EdgeInsets.symmetric(horizontal: size.width*0.03,vertical: size.height*0.04),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.of(context).push(
//                         MaterialPageRoute(
//                           builder: (context) => const TwoOnboardingScreen(),
//                         ),
//                       );
//                     },
//                     child: Icon(Icons.arrow_back, color: Colors.green),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//
//                           Navigator.of(context).pushNamedAndRemoveUntil(
//                             '/home',
//                                 (route) => false,
//                           );
//                     },
//                     child: Icon(Icons.arrow_forward, color: Colors.green),
//                   ),
//                 ],
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
