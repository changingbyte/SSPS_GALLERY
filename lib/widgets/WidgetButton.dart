// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';
import 'package:ssps_gallery/widgets/Txt.dart';
import 'package:lottie/lottie.dart'; // Make sure you have added lottie package


import '../utils/AppColors.dart';

class WidgetButton extends StatelessWidget {
  const WidgetButton({
    super.key,
    required this.onPressed,
    required this.text,
    this.fontSize = 20,
    this.backgroundColor,
    this.isReverse = false,
  });

  final GestureTapCallback onPressed;
  final String text;
  final double fontSize;
  final Color? backgroundColor;
  final bool isReverse;

  @override
  Widget build(
    BuildContext context,
  ) {
    return InkWell(
      onTap: onPressed,
      child: Container(
        height: 44,
        width: MediaQuery.of(context).size.width / 2.2,
        decoration: BoxDecoration(
            color: isReverse ? white : backgroundColor ?? primaryColor,
            borderRadius: BorderRadius.all(
              Radius.circular(5),
            ),
            border: Border.all(color: isReverse ? primaryColor : white, width: 1.5)),
        child: Center(
          child: Txt(
            text,
            fontSize: fontSize,
            fontFamily: fontLeague,
            color: isReverse ? primaryColor : bgColor,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}





class NoDataFound extends StatelessWidget {
  final String message;
  final String? animationPath; // Optional animation path

  const NoDataFound({
    Key? key,
    this.message = "Sorry!! No Image Found", // Default message
    this.animationPath = 'assets/animation/no_data_found.json', // Default Lottie animation
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.only(top: 5),
          child: Lottie.asset(
            animationPath!, // Load animation
            frameRate: FrameRate.max,
          ),
        ),
        SizedBox(height: 10), // Add some spacing between animation and text
        Text(
          message, // Display message
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w900,
          ),
        ),
      ],
    );
  }
}
