// import 'package:flutter/material.dart';
// import 'package:practices_app/core/constants/app_assets.dart';
// import 'package:practices_app/core/constants/app_strings.dart';
// import '../../../core/widgets/custom_btn.dart';
// import '../../home/view/home_screen.dart';
// import 'onboarding_screen_one.dart';
// import 'onboarding_screen_three.dart';
//
// class TwoOnboardingScreen extends StatefulWidget {
//   const TwoOnboardingScreen({super.key});
//
//   @override
//   State<TwoOnboardingScreen> createState() => _TwoOnboardingScreenState();
// }
//
// class _TwoOnboardingScreenState extends State<TwoOnboardingScreen> {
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
//         actions: [
//           TextButton(
//             onPressed: () {
//               Navigator.of(context).pushReplacement(
//                 MaterialPageRoute(builder: (context) => const HomeScreen()),
//               );
//             },
//             child: const Text("SKIP", style: TextStyle(color: Colors.white)),
//           ),
//         ],
//       ),
//       body: SafeArea(
//         child: Column(
//           children: [
//             Expanded(
//               child: SingleChildScrollView(
//                 child: Column(
//                   children: [
//                      SizedBox(height: size.width*0.2),
//                     Image.asset(
//                       AppAssets.checkOut,
//                       width: isSmallScreen ? size.width * 0.7 : 400,
//                       height: isSmallScreen ? size.height * 0.7 : 300,
//                       fit: BoxFit.contain,
//                     ),
//                     //  SizedBox(height:size.width*0.016),
//                     // Padding(
//                     //   padding:  EdgeInsets.symmetric(horizontal: size.width*0.1),
//                     //   child: Text(
//                     //     AppStrings.textCommentsTwo,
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
//             Padding(
//               padding:  EdgeInsets.symmetric(horizontal: size.width*0.03,vertical: size.height*0.04),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.of(context).push(
//                         MaterialPageRoute(
//                           builder: (context) => const OneOnboardingScreen(),
//                         ),
//                       );
//                     },
//                     child: Icon(Icons.arrow_back, color: Colors.green),
//                   ),
//                   ElevatedButton(
//                     onPressed: () {
//                       Navigator.of(context).push(
//                         MaterialPageRoute(
//                           builder: (context) => const ThreeOnboardingScreen(),
//                         ),
//                       );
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
