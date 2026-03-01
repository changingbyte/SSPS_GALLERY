// 🐦 Flutter imports:
import 'package:flutter/material.dart';

// 📦 Package imports:
import 'package:flutter_svg/svg.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';

// 🌎 Project imports:

class OkToastMessage {
  static showErrorOkToast(String msg, {ToastPosition? position}) {
    return showToastWidget(
      errorWidget(msg),
      position: position ?? ToastPosition.top,
      duration: const Duration(seconds: 3),
    );
  }

  static showWarningOkToast(String msg, {ToastPosition? position}) {
    return showToastWidget(
      warningWidget(msg),
      position: position ?? ToastPosition.top,
      duration: const Duration(seconds: 3),
    );
  }

  static showSuccessOkToast(String msg, {ToastPosition? position}) {
    return showToastWidget(
      successWidget(msg),
      position: position ?? ToastPosition.top,
      duration: const Duration(seconds: 3),
    );
  }

  static showInfoOkToast(String msg, {ToastPosition? position}) {
    return showToastWidget(
      infoWidget(msg),
      position: position ?? ToastPosition.top,
      duration: const Duration(seconds: 5),
    );
  }

  static Container errorWidget(String msg) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: errorToast,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: errorToastBorder),
      ),
      //height: 42,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          //SvgPicture.asset(Assets.utilities.svg.error),
          const Icon(Icons.error, color: Colors.red),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              msg,
              maxLines: 3,
              style: TextStyle(
                color: primary_3,
                fontFamily: fontLeague,
                fontSize: 16,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Container successWidget(String msg) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: successToast,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: successToastBorder),
      ),
      //height: 42,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Icon(Icons.task_alt_sharp, color: whatsapp_color),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              msg,
              maxLines: 3,
              style: TextStyle(
                color: primary_3,
                fontFamily: fontLeague,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Container infoWidget(String msg) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: successToast,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: successToastBorder),
      ),
      //height: 42,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          Icon(
            Icons.info_outline,
            color: blue_1,
          ),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              msg,
              maxLines: 3,
              style: TextStyle(
                color: primary_3,
                fontFamily: fontLeague,
                fontSize: 16,
                fontWeight: FontWeight.w400,
                height: 1.3,
              ),
            ),
          ),
        ],
      ),
    );
  }

  static Container warningWidget(String msg) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 25),
      decoration: BoxDecoration(
        color: yellow_5,
        borderRadius: BorderRadius.circular(4),
        border: Border.all(color: yellow_2),
      ),
      //height: 42,
      width: double.infinity,
      padding: const EdgeInsets.all(10),
      child: Row(
        children: [
          // SvgPicture.asset(Assets.utilities.svg.warning),
          const Icon(Icons.warning, color: Colors.amberAccent),
          const SizedBox(width: 16),
          Flexible(
            child: Text(
              msg,
              maxLines: 3,
              style: TextStyle(
                color: primary_3,
                fontFamily: fontLeague,
                fontSize: 16,
                height: 1.3,
                fontWeight: FontWeight.w400,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
