import 'package:flutter/material.dart';

import '../../../core/constants/app_assets.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_sizes.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircleAvatar(
              child: Image.asset(AppAssets.cottonShirt),
            ) ,
            const Text("Muhammad",style: TextStyle(fontSize: AppSizes.text20,color:AppColors.black),),
            const Text("Abdul",style: TextStyle(fontSize: AppSizes.text20,color:AppColors.black),),
            const Text("Saboor",style: TextStyle(fontSize: AppSizes.text20,color:AppColors.black),),
            const Text("Khan",style: TextStyle(fontSize: AppSizes.text20,color:AppColors.black),),
          ],
        ),
      )
    );
  }
}
