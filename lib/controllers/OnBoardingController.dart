import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/models/AppDataResponse.dart';
import 'package:ssps_gallery/utils/toast_message.dart';
import '../helper/PreferenceHelper.dart';
import '../models/MobileNumberResponse.dart';

import '../utils/Strings.dart';
import '../utils/common_http.dart';

class OnBoardingController extends GetxController {
  bool isLoading = false;
  bool isAgreeTerms = false;
  bool isResendTimerShow = false;
  int status = 0;

  RxBool isNextBtnEnabled = false.obs;
  MobileNumberResponse? mobileNumberResponse;
  late AppData appResponse;
  RxBool showError = false.obs;

  Rx<OtpTimer> showTimer = OtpTimer(
    showTimer: false,
    startTimer: 30,
    error: false,
  ).obs;

  Rx<ResendCode> showResend = ResendCode(
    text: "Resend",
    showResend: false,
  ).obs;

  TextEditingController otpController = TextEditingController();
  RxString otpAppSignature = RxString("");
  bool isOtpInvalidError = false;

  /// Returns [MobileNumberResponse] on success (200/201/202), null otherwise.
  Future<MobileNumberResponse?> enterNumberApi({required String number, required String appSignature , required String type, String? pin}) async {
    try {
      progressDataLoading(true);
      final normalizedAppString = appSignature.trim().isEmpty ? "SpSSgallery" : appSignature.trim();
      var jsonPayload = jsonEncode({"Mobile": number, "appString": normalizedAppString, "login_type": type});

      if (pin != null) {
         jsonPayload = jsonEncode({"Mobile": number, "appString": normalizedAppString, "login_type": type,"pin":pin});
      }


      http.Response response = await HttpApi.postApi(
        apiUrl: "users/mobile_number_check",
        isAuthToken: false,
        jsonPayload: jsonPayload,
      );

      progressDataLoading(false);
      if (response.statusCode == 200 || response.statusCode == 201 || response.statusCode == 202) {
        mobileNumberResponse = MobileNumberResponse.fromJson(json.decode(response.body));
        status = mobileNumberResponse?.pin == '0' ? 201 : response.statusCode;
        if (response.statusCode == 202)
          OkToastMessage.showSuccessOkToast(Strings.genratePin,
            position: ToastPosition.bottom,
          );
        return mobileNumberResponse;
      } else {
        OkToastMessage.showErrorOkToast(
          Strings.somethingWentWrong,
          position: ToastPosition.bottom,
        );
        return null;
      }
    } catch (e) {
      progressDataLoading(false);
      OkToastMessage.showErrorOkToast(
        Strings.somethingWentWrong,
        position: ToastPosition.bottom,
      );
      return null;
    }
  }


  getAppDetailsApi() async {
    try {
      http.Response response = await HttpApi.getApi(
        apiUrl: "app/details/",
        isAuthToken: false,
      );
      print('RESPONSE********** ${response.body}');
      if (response.statusCode == 200 ) {
        appResponse =  AppData.fromJson(json.decode(response.body));
        final appResponseString = jsonEncode(appResponse);

        // Save it in PreferenceHelper
        final preferenceHelper = PreferenceHelper();
        preferenceHelper.saveAppResponse(appResponseString);

      } else {
        print('RESPONSE**********${response.body}');
        var data = {
            "intro_screens": [
              "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/intro1.png",
              "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/intro2.png",
              "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/intro3.png"
            ],
            "splash_screen": "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/splash.png",
            "app_gif": "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/otp.gif",
            "primaryColor": "#000000",
            "secondaryColor": "#000000",
            "poc_app":"+919375715690"
        };
        appResponse =  AppData.fromJson(data);
        print(appResponse.appGif);
        final appResponseString = jsonEncode(appResponse);

        // Save it in PreferenceHelper
        final preferenceHelper = PreferenceHelper();
        preferenceHelper.saveAppResponse(appResponseString);
      }
    } catch (e) {

      progressDataLoading(false);
      OkToastMessage.showErrorOkToast(
        Strings.somethingWentWrong,
        position: ToastPosition.bottom,
      );
      print("ERROR  ::  $e");
      var data = {
        "intro_screens": [
          "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/intro1.png",
          "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/intro2.png",
          "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/intro3.png"
        ],
        "splash_screen": "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/intro/splash.png",
        "app_gif": "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/otp.gif",
        "primaryColor": "#000000",
        "secondaryColor": "#000000",
        "poc_app":"+919375715690"
      };
      appResponse =  AppData.fromJson(data);
      print(appResponse.appGif);
      final appResponseString = jsonEncode(appResponse);

      // Save it in PreferenceHelper
      final preferenceHelper = PreferenceHelper();
      preferenceHelper.saveAppResponse(appResponseString);
    }
  }



  void updateResendTimerShow(bool val) {
    isResendTimerShow = val;
    update();
  }

  void progressDataLoading(bool isProgress) {
    isLoading = isProgress;
    update();
  }

  void updateTermsOfCond(bool isAgreeTerms1) {
    isAgreeTerms = isAgreeTerms1;
    update();
  }
}

class ResendCode {
  ResendCode({this.text, this.showResend});

  String? text;
  bool? showResend;
}

class OtpTimer {
  OtpTimer({this.showTimer, this.startTimer, this.error});
  bool? showTimer;
  int? startTimer;
  bool? error;
}
