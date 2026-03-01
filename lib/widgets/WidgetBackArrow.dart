// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';

import '../utils/AppColors.dart';

class WidgetBackArrow extends StatelessWidget {
  final GestureTapCallback onPressed;

  WidgetBackArrow({required this.onPressed,

  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Container(
          height: 40,width: 40,
          decoration: const BoxDecoration(
              color: primaryColor,
              borderRadius: BorderRadius.all(Radius.circular(14.0))
          ),
          child: Padding(
            padding: const EdgeInsets.only(left:8.0),
            child: Center(child: Icon(Icons.arrow_back_ios,color: white,size: 28,)),
          )),
    );
  }
}