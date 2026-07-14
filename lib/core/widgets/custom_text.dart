import 'package:flutter/cupertino.dart';
import '../constants/app_colors.dart';

class CustomText1 extends StatefulWidget {
  final String? text;
  final double? fontSize;


  const CustomText1( {super.key,  this.text, this.fontSize});

  @override
  State<CustomText1> createState() => _CustomTextState();
}

class _CustomTextState extends State<CustomText1> {
  @override
  Widget build(BuildContext context) {
    return Text(
      widget.text!,
      style: TextStyle(
        fontSize: widget.fontSize,
        fontWeight: FontWeight.bold,
        color: AppColors.textWhite,
      ),
    );
  }
}
