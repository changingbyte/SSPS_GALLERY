// ignore_for_file: prefer_const_constructors

import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:ssps_gallery/ui/portfolio.dart';
import '../../controllers/OnBoardingController.dart';
import '../../helper/PreferenceHelper.dart';
import '../../models/AppDataResponse.dart';
import '../SelfieScreen.dart';
import 'IntroScreen.dart';
import '../../utils/AppColors.dart';


import '../DashboardScreen.dart';
import '../EventScreen.dart';
import 'MobileNumberScreen.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    // TODO: implement initState
    super.initState();

    Timer(Duration(seconds: 2), () {
      // Get.off(EventScreen());
      handleNavigation();
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: red1Color, // status bar color
          statusBarIconBrightness: Brightness.light, // status bar icon color
        ),
      ),
      body: Center(
        child: Image.network(
          "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/splash.png",
          fit: BoxFit.cover,
          height: size.height,
          width: size.width,
          errorBuilder: (_, __, ___) => Container(
            color: Colors.grey.shade300,
            height: size.height,
            width: size.width,
          ),
        ),
      ),
    );
  }
}


Future<void> handleNavigation() async {
  OnBoardingController onBoardingController = Get.put(OnBoardingController());
  await onBoardingController.getAppDetailsApi();
  PreferenceHelper preferenceHelper = PreferenceHelper();

  final appResponseString = preferenceHelper.getAppResponse();
  final Map<String, dynamic> appResponseJson = jsonDecode(appResponseString!);
  AppData appData = AppData.fromJson(appResponseJson);
  bool isIntroVisited = await preferenceHelper.getIsIntroVisited() ?? false;
  if (isIntroVisited) {
    if (preferenceHelper.getIsMobileVerified()) {
      if (preferenceHelper.getEventId().isNotEmpty) {
        Get.off(DashboardScreen());
      } else {
        Get.off(EventScreen());
      }
    } else {
      Get.off(PortfolioPage());
    }
  } else {
    Get.off(IntroScreen());
  }
}