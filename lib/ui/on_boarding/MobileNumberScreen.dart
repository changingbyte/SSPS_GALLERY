// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/ui/on_boarding/SplashScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppCommonFunction.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';
import 'package:ssps_gallery/utils/Strings.dart';
import 'package:ssps_gallery/utils/toast_message.dart';
import 'package:sms_autofill/sms_autofill.dart';

import '../../controllers/OnBoardingController.dart';
import '../../helper/PreferenceHelper.dart';
import '../../models/AppDataResponse.dart';
import '../../utils/FieldValidator.dart';
import '../../widgets/TextFormInputField.dart';
import '../../widgets/Txt.dart';
import '../../widgets/WidgetButton.dart';
import '../EventScreen.dart';
import '../portfolio.dart';
import 'OtpScreen.dart';

class MobileNumberScreen extends StatefulWidget {
  const MobileNumberScreen({Key? key,String gif = ""}) : super(key: key);

  @override
  State<MobileNumberScreen> createState() => _MobileNumberScreenState();
}

class _MobileNumberScreenState extends State<MobileNumberScreen> {
  final formKey = GlobalKey<FormState>();
  TextEditingController numberController = TextEditingController();
  OnBoardingController onBoardingController = Get.put(OnBoardingController());

  @override
  void dispose() {
    super.dispose();
    SmsAutoFill().unregisterListener();
    clearTextField();
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AppData appData;

    PreferenceHelper preferenceHelper = PreferenceHelper();
    final appResponseString = preferenceHelper.getAppResponse();
    if (appResponseString != null) {
      final Map<String, dynamic> appResponseJson = jsonDecode(appResponseString);
      appData = AppData.fromJson(appResponseJson);
    }
    else{
      appData = AppData.fromJson({});
    }





    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: false,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: red1Color, // status bar color
          statusBarIconBrightness: Brightness.light, // status bar icon color
        ),
      ),
      body: GetBuilder(
        builder: (OnBoardingController controller) {
          return Stack(
            children: [
              Container(
                alignment: Alignment.bottomCenter,
                decoration: BoxDecoration(
                    image: DecorationImage(image: NetworkImage(appData.appGif!), fit: BoxFit.fitHeight)),
                child: Container(
                  height: size.height / 1.37,
                  decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(topRight: Radius.circular(30), topLeft: Radius.circular(30)),
                      boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 8, spreadRadius: 2)]),
                  child: Column(
                    children: [
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 50, left: 30),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Mobile', style: titleStyle, textAlign: TextAlign.center),
                              Padding(
                                padding: const EdgeInsets.only(top: 20, right: 20),
                                child: Form(
                                  key: formKey,
                                  child: TextFormInputField(
                                    controller: numberController,
                                    hintText: 'Enter Mobile number',
                                    keyboardType: TextInputType.phone,
                                    onChanged: (value) {
                                      if (value.length > 10) {
                                        numberController.text =
                                            numberController.text.substring(0, numberController.text.length - 1);
                                        numberController.selection = TextSelection.fromPosition(
                                            TextPosition(offset: numberController.text.length));
                                      }
                                    },
                                    validator: (value) => FieldValidator.validateMobile(value!.trim().toString()),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                       Padding(
                        padding: const EdgeInsets.only(bottom: 20),
                        child: WidgetButton(
                          text: 'Enter PIN',
                          onPressed: () async {
                            final signature = await SmsAutoFill().getAppSignature;
                            if (formKey.currentState!.validate()) {
                              if (await checkInternet()) {
                                onBoardingController
                                    .enterNumberApi(
                                  number: numberController.text,
                                  appSignature: signature, type: 'PIN',
                                )
                                    .then((value) {
                                      if (controller.mobileNumberResponse.otp == '123456')
                                      {PreferenceHelper().saveIsMobileVerified(true);
                                      PreferenceHelper().saveAuthToken(controller.mobileNumberResponse.authToken!);
                                      PreferenceHelper().saveMobileNumber(controller.mobileNumberResponse.mobile!);
                                      Get.offAll(EventScreen());
                                      OkToastMessage.showSuccessOkToast(
                                      "User Logged SuccessFully",
                                      position: ToastPosition.bottom,
                                      );

                                      }
                                      else {
                                  if (controller.mobileNumberResponse.mobile == numberController.text) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => OtpScreen(
                                          otp: controller.status == 201 ? controller.mobileNumberResponse.otp ?? "" : controller.mobileNumberResponse.pin ?? "" ,
                                          userName: controller.mobileNumberResponse.name ?? "",
                                          mobileNumber: controller.mobileNumberResponse.mobile ?? "",
                                          token: controller.mobileNumberResponse.authToken ?? "",
                                          pageType: controller.status == 201 ? 'OTP' : 'PIN' ,
                                          status : controller.status
                                        ),
                                      ),
                                    );
                                  }
                                }});
                              } else {
                                return OkToastMessage.showErrorOkToast(
                                  Strings.checkInternet,
                                  position: ToastPosition.bottom,
                                );
                              }
                            }
                          },
                        ),
                      ),
                       Padding(
                        padding: const EdgeInsets.only(bottom: 200),
                        child: WidgetButton(
                          text: 'Get OTP',
                          onPressed: () async {
                            final signature = await SmsAutoFill().getAppSignature;
                            if (formKey.currentState!.validate()) {
                              if (await checkInternet()) {
                                onBoardingController
                                    .enterNumberApi(
                                  number: numberController.text,
                                  appSignature: signature,
                                  type: 'OTP'
                                )
                                    .then((value) {

                                  if (controller.mobileNumberResponse.otp == '123456')
                                    {PreferenceHelper().saveIsMobileVerified(true);
                                    PreferenceHelper().saveAuthToken(controller.mobileNumberResponse.authToken!);
                                    PreferenceHelper().saveMobileNumber(controller.mobileNumberResponse.mobile!);
                                    Get.offAll(EventScreen());
                                    OkToastMessage.showSuccessOkToast(
                                      "User Logged SuccessFully",
                                      position: ToastPosition.bottom,
                                    );

                                    }
                                  else {
                                  if (controller.mobileNumberResponse.mobile == numberController.text) {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => OtpScreen(
                                          otp: controller.mobileNumberResponse.otp ?? "",
                                          userName: controller.mobileNumberResponse.name ?? "",
                                          mobileNumber: controller.mobileNumberResponse.mobile ?? "",
                                          token: controller.mobileNumberResponse.authToken ?? "",
                                          pageType: 'OTP',
                                          status: controller.status,
                                        ),
                                      ),
                                    );
                                  }
                                }});
                              } else {
                                return OkToastMessage.showErrorOkToast(
                                  Strings.checkInternet,
                                  position: ToastPosition.bottom,
                                );
                              }
                            }
                          },
                        ),
                      ),


                    ],
                  ),
                ),
              ),
              controller.isLoading ? AppCommonFunction.commonCircular() : Container(),
            ],
          );
        },
      ),
    );
  }

  clearTextField() {
    numberController.clear();
  }
}
