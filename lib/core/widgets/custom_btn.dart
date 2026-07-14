

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class CustomBtn extends StatelessWidget {

  final String text;
  final VoidCallback onPressed;

  const CustomBtn({
    super.key,
    required this.text,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context){
    return  ElevatedButton(
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.btnColorTeal,
      ),
      onPressed: onPressed,
      child: Text(
        text,
        style: TextStyle(color: AppColors.textWhite),
      ),
    );
  }
}