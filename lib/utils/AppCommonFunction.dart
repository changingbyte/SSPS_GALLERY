import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/material.dart';
import 'package:ssps_gallery/utils/AppColors.dart';

class AppCommonFunction {
  /*static bool isLargeDeviceHeight(){
    print("Get.height ${MediaQuery.of(context).size}");
    return Get.height>600 ? true :false;
  }

  static bool isLargeDeviceWidth(){
    return Get.width>350 ? true :false;
  }*/

  /*static flutterToast(String? msg, bool isSuccess) {
    Fluttertoast.showToast(
        msg: msg.toString(),
        fontSize: 14.0,
        backgroundColor: isSuccess ? primaryColor : Colors.redAccent,
        textColor: white,
        toastLength: Toast.LENGTH_SHORT
    );
  }*/

  static Widget commonCircular() {
    return const Center(
      child: CircularProgressIndicator(valueColor: AlwaysStoppedAnimation<Color>(primaryColor)),
    );
  }
}

void printWrapped(String text) {
  final pattern = RegExp('.{1,800}'); // 800 is the size of each chunk
  pattern.allMatches(text).forEach((match) => print(match.group(0)));
}

class ScrollGlow extends ScrollBehavior {
  @override
  Widget buildOverscrollIndicator(BuildContext context, Widget child, ScrollableDetails details) {
    return child;
  }
}

BoxDecoration bgImage() {
  return const BoxDecoration(color: BG
      /*image: DecorationImage(
      image: AssetImage('assets/images/wed14.jpg'),
      fit: BoxFit.cover,
      colorFilter: ColorFilter.linearToSrgbGamma(),
    ),*/
      );
}

///for internet connectivity check
Future<bool> checkInternet() async {
  var connectivityResult = await (Connectivity().checkConnectivity());
  if (connectivityResult == ConnectivityResult.mobile) {
    return true;
  } else if (connectivityResult == ConnectivityResult.wifi) {
    return true;
  }
  return false;
}
