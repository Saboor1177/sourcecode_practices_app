import 'dart:ffi';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../ui_helper/util_.dart';

class RoundedBtn extends StatelessWidget {
  final String? btnName;
  final Icon? icon;
  final Color? bgColor;
  final VoidCallback? callback;

  const RoundedBtn({
    super.key,
    required this.btnName,
    required this.icon,
    this.bgColor = Colors.red,
    this.callback,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(onPressed: () {
     callback!();
    }, child: Text('Button Press',style: mTextStyle15(),));
  }
}
