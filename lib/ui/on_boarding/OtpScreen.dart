// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:sms_autofill/sms_autofill.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';
import 'package:ssps_gallery/utils/toast_message.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

import '../../controllers/OnBoardingController.dart';
import '../../helper/PreferenceHelper.dart';
import '../../utils/AppColors.dart';

// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables
import 'package:ssps_gallery/ui/EventScreen.dart';
import '../../widgets/WidgetButton.dart';
import '../../models/AppDataResponse.dart';


class OtpScreen extends StatefulWidget {
  final String otp;
  final String mobileNumber;
  final String userName;
  final String token;
  final String pageType;
  final int status;
  const OtpScreen(
      {super.key, required this.otp, required this.mobileNumber, required this.userName, required this.token , required this.pageType,required this.status});

  @override
  State<OtpScreen> createState() => _OtpScreenState();
}

class _OtpScreenState extends State<OtpScreen> {
  OnBoardingController controller = Get.put(OnBoardingController());

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    AppData appData;

    PreferenceHelper preferenceHelper = PreferenceHelper();
    final appResponseString = preferenceHelper.getAppResponse();
    final Map<String, dynamic> appResponseJson = jsonDecode(appResponseString!);
    appData = AppData.fromJson(appResponseJson);
    return SafeArea(
      child: Scaffold(
        resizeToAvoidBottomInset: false,
        body: Stack(
          children: [
            Positioned.fill(
              child: Image.network(
                appData.appGif ?? '',
                fit: BoxFit.cover,
                errorBuilder: (_, __, ___) => Container(color: Colors.grey.shade200),
              ),
            ),
            Container(
              alignment: Alignment.bottomCenter,
              child: Container(
            height: size.height / 1.37,
            decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.only(topRight: Radius.circular(30), topLeft: Radius.circular(30)),
                boxShadow: [BoxShadow(color: Colors.black45, blurRadius: 8, spreadRadius: 2)]),
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.only(top: 80),
                  child:    Text('${widget.pageType}' , style: titleStyle),
                ),
                Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: otpField(
                    controller: controller,
                    mobile: widget.mobileNumber,
                    context: context,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 70),
                  child: WidgetButton(
                    text: widget.pageType == "GENERATE PIN" ? widget.pageType : 'Submit',
                    onPressed: () async {
                      if (widget.otp == '123456')
                        { PreferenceHelper().saveIsMobileVerified(true);
                        PreferenceHelper().saveAuthToken(widget.token);
                        PreferenceHelper().saveMobileNumber(widget.mobileNumber);
                        Get.offAll(EventScreen()); }
                      else {
                      if (controller.otpController.text == widget.otp) {
                        if (widget.status == 201)
                          {
                            Get.offAll(OtpScreen(
                              otp:widget.otp,
                              mobileNumber: widget.mobileNumber,
                              userName: widget.userName,
                              token: widget.token,
                              pageType: "GENERATE PIN",
                              status: widget.status,
                            ));
                          }

                        else {
                          PreferenceHelper().saveIsMobileVerified(true);
                          PreferenceHelper().saveAuthToken(widget.token);
                          PreferenceHelper().saveMobileNumber(widget.mobileNumber);
                          Get.offAll(EventScreen());
                        }
                      } else {
                        if (widget.pageType == 'GENERATE PIN') {
                          print("herrrrrrrrrr");
                          final signature = await SmsAutoFill().getAppSignature;
                          controller.enterNumberApi(number: widget.mobileNumber, appSignature: signature, type: "GENERATE_PIN",pin: controller.otpController.text);
                          PreferenceHelper().saveIsMobileVerified(true);
                          PreferenceHelper().saveAuthToken(widget.token);
                          PreferenceHelper().saveMobileNumber(widget.mobileNumber);
                          Get.offAll(EventScreen());
                        }
                        else {
                          OkToastMessage.showErrorOkToast(
                            "Invalid ${widget.pageType}",
                            position: ToastPosition.bottom,
                          );
                        }
                      }
                    }},
                  ),
                ),
              ],
            ),
          ),
        ),
          ],
        ),
      ),
    );
  }

  Widget otpField({required OnBoardingController controller, required String mobile, required BuildContext context}) {
    return SizedBox(
      width: Get.width,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.only(bottom: 24),
            //width: Get.width * 0.65,
            width: Get.width * 0.85,
            child: PinCodeTextField(
              autoDismissKeyboard: true,
              autoUnfocus: true,
              autoDisposeControllers: false,
              autoFocus: true,
              isError: controller.isOtpInvalidError,
              //backgroundColor: BG,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              appContext: context,
              controller: controller.otpController,
              length: 6,
              textStyle: TextStyle(
                fontFamily: fontLeague,
                fontWeight: FontWeight.w400,
                fontSize: 18,
                color: primary_2,
              ),
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              animationType: AnimationType.fade,
              cursorColor: Colors.black,
              animationDuration: const Duration(milliseconds: 300),
              enableActiveFill: true,
              keyboardType: TextInputType.number,
              boxShadows: [
                BoxShadow(
                  spreadRadius: 1,
                  color: controller.isOtpInvalidError ? red_1 : primary_1,
                  offset: controller.isOtpInvalidError ? const Offset(0, 0) : const Offset(3, 3),
                ),
              ],
              pinTheme: PinTheme(
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(0),
                fieldHeight: 60,
                fieldWidth: 44,
                selectedFillColor: white,
                activeFillColor: white,
                activeColor: white,
                borderWidth: 1,
                inactiveColor: white,
                inactiveFillColor: white,
                selectedColor: white,
              ),
              onCompleted: (v) {
                controller.isNextBtnEnabled = true.obs;

/*
widget.controller.callValidateOtp(
                    number: widget.mobile,
                    otp: widget.controller.otpController.text,
                  )
                      .then((value) {
                    setState(() {
                      widget.controller.isOtpInvalidError;
                    });
                  });
*/
              },
              onChanged: (value) {
                if (value.length < 6) {
                  controller.isNextBtnEnabled = false.obs;
                  controller.isOtpInvalidError = false;
                }
                if (controller.showError.value) {
                  controller.showError(false);

                  controller.showTimer(
                    OtpTimer(
                      showTimer: false,
                      startTimer: 0,
                      error: controller.showError.value,
                    ).obs as OtpTimer?,
                  );
                }
              },
            ),
          ),

          /*
          true
              ? Visibility(
                  visible: true,
                  child: GestureDetector(
                    onTap: () {},
                    child: FittedBox(
                      child: Text(
                        "Resend Code",
                        style: TextStyle(
                          color: primary_2,
                          fontFamily: fontLeague,
                          fontWeight: FontWeight.w400,
                          fontSize: 14,
                          height: 1.3,
                          decoration: TextDecoration.underline,
                        ),
                      ),
                    ),
                  ),
                )
              : Visibility(
                  visible: controller.showResend.value.showResend!,
                  child: RichText(
                    text: TextSpan(
                      text: controller.showResend.value.text!,
                      style: TextStyle(
                        color: primary_2,
                        fontFamily: fontLeague,
                        fontWeight: FontWeight.w400,
                        fontSize: 14,
                        height: 1.3,
                      ),
                      children: [
                        TextSpan(
                          text: Strings.resendCode,
                          recognizer: TapGestureRecognizer()..onTap = () {},
                          style: TextStyle(
                            color: primary_1,
                            fontFamily: fontLeague,
                            fontWeight: FontWeight.w400,
                            fontSize: 14,
                            height: 1.3,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ],
                    ),
                  ),
                )
          */
        ],
      ),
    );
  }
}
