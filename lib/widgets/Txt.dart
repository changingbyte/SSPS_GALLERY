import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

class Txt extends StatelessWidget {
  String text;
  double fontSize;
  FontWeight fontWeight;
  Color color;
  TextOverflow overflow;
  int maxLines;
  TextDecoration decoration;
  double? height;
  String? fontFamily;
  bool? softWrap;
  TextAlign? textAlign;

  Txt(
    this.text, {
    this.fontSize = 16,
    this.fontWeight = FontWeight.normal,
    this.color = Colors.black87,
    this.overflow = TextOverflow.visible,
    this.maxLines = 3,
    this.decoration = TextDecoration.none,
    this.height,
    this.fontFamily,
    this.softWrap,
    this.textAlign
  });

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        color: color,
        fontSize: fontSize,
        fontFamily: fontFamily,
        fontWeight: fontWeight,
        decoration: decoration,
        height: height,
      ),
      overflow: overflow,
      textAlign: textAlign,
      maxLines: maxLines,
      softWrap: softWrap,
      textScaleFactor: 1.0,
    );
  }
}
