// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../utils/AppColors.dart';

class TextFormInputField extends StatelessWidget {

  final TextEditingController? controller;
  final String? hintText;
  final IconData? iconSuffix;
  final IconData? iconPrefix;
  final TextInputType? keyboardType;
  final int? maxLength;
  final bool enable;
  final int? minLine;
  Iterable<String>? autofill;
  final GestureTapCallback? onPressedSuffix;
  final FormFieldValidator<String>? validator;
  final FormFieldSetter<String>? onSaved;
  final FocusNode? focusNode;
  ValueChanged<String>? onChanged;

  TextFormInputField({ this.hintText,
    this.controller,
    this.iconSuffix,
    this.iconPrefix,
    this.onPressedSuffix,
    this.keyboardType,
    this.maxLength,
    this.autofill,
    this.minLine,
    this.enable = true,
    this.validator,
    this.onChanged,
    this.onSaved,
    this.focusNode});

  @override
  Widget build(BuildContext context,) {
    return Padding(
      padding: const EdgeInsets.all(4.0),
      child: TextFormField(
        cursorColor: primaryColor,
        style: TextStyle(color: primaryColor,fontWeight: FontWeight.w500),
        validator: validator,
        onSaved: onSaved,
        onChanged: onChanged,
        controller: controller,
        focusNode: focusNode,
        keyboardType: keyboardType ?? TextInputType.text,
        maxLength: maxLength,
        minLines: minLine,
        enabled: enable,
        autofillHints: autofill,
        enableSuggestions: true,
        decoration:  InputDecoration(
          border: InputBorder.none,
          hintText: hintText,
          contentPadding:  EdgeInsets.symmetric(vertical: 10.0,horizontal:8.0),
          hintStyle: TextStyle(color: primaryColor), filled: true,
          disabledBorder: outLineBorder(),
          focusedBorder: outLineBorder(),
          enabledBorder: outLineBorder(),
          errorBorder: outLineBorder(),
          prefixIcon: iconPrefix==null? null: Icon(iconPrefix,color: primaryColor),
          suffixIcon:  iconSuffix==null? null: InkWell(
              onTap: onPressedSuffix,
              child: Icon(iconSuffix,color: primaryColor)),
          /*  errorStyle: TextStyle(fontSize: 11, height: 0.3,
           ),*/
          //counterStyle: TextStyle(color: AppColors.primaryColor,height: 0.3),
        ),


      ),
    );
  }

  OutlineInputBorder outLineBorder(){
    return OutlineInputBorder(
        borderRadius: BorderRadius.all(Radius.circular(5.0)),
        borderSide: BorderSide(color: Colors.transparent,width: 0.5));
  }

}






