// ignore_for_file: prefer_const_literals_to_create_immutables, prefer_const_constructors

import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/ui/DashboardScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppCommonFunction.dart';
import 'dart:io' as io;
import '../controllers/SelfieController.dart';
import '../helper/PreferenceHelper.dart';
import '../utils/Strings.dart';
import '../utils/toast_message.dart';
import '../widgets/Txt.dart';
import '../widgets/WidgetButton.dart';

class SelfieScreen extends StatefulWidget {
  SelfieScreen({super.key, this.isShowBackButton = false,this.tag = "N.A"});

  bool isShowBackButton;
  String tag;

  @override
  State<SelfieScreen> createState() => _SelfieScreenState();
}

class _SelfieScreenState extends State<SelfieScreen> {
  SelfieController selfieController = Get.put(SelfieController());

  @override
  void initState() {
    super.initState();
    selfieController.selectedImage = null;
    // print('AuthToken---  ${PreferenceHelper().getAuthToken()}');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: primaryColor,
        title: Text("Click Selfie",style: TextStyle(color: white),),
        leading: widget.isShowBackButton
            ? IconButton(
                icon: Icon(Icons.arrow_back,color: white,),
                onPressed: () {
                  if(widget.tag=="N.A")
                    Get.back();
                  else
                    Get.off(DashboardScreen());

                },
              )
            : SizedBox.shrink(),
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: primaryColor, // status bar color
          statusBarIconBrightness: Brightness.light, // status bar icon color
        ),
        actions: [
          GestureDetector(
            onTap: () {
              OkToastMessage.showInfoOkToast(
                "Your selfie will be use for find your image from list of images.",
                position: ToastPosition.bottom,
              );
            },
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Icon(Icons.info,color: white,),
            ),
          ),
        ],
      ),
      body: GetBuilder(
        builder: (SelfieController controller) {
          return controller.selectedImage == null
              ? Padding(
                  padding: const EdgeInsets.all(25),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Center(child: Icon(Icons.account_circle, size: 70, color: primaryColor)),
                      Padding(
                        padding: const EdgeInsets.only(top: 25, bottom: 10),
                        child: Txt(
                          "A Photo from you",
                          fontSize: 22,
                          fontWeight: FontWeight.w400,
                        ),
                      ),
                      Txt(
                        "please make sure your photo clearly shows your face",
                        fontSize: 18,
                        fontWeight: FontWeight.w400,
                        textAlign: TextAlign.center,
                      ),
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 25),
                        child: WidgetButton(
                          text: 'Take Photo',
                          fontSize: 18,
                          onPressed: () async {
                            final XFile? image = await ImagePicker()
                                .pickImage(source: ImageSource.camera, preferredCameraDevice: CameraDevice.front);

                            controller.setSelectedImage(image!);
                          },
                        ),
                      ),
                    ],
                  ),
                )
              : Stack(
                  children: [
                    Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          child: Image.file(
                            File(selfieController.selectedImage!.path),
                            fit: BoxFit.cover,
                            width: Get.width,
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.only(top: 40, bottom: 20),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                            children: [
                              WidgetButton(
                                text: 'Submit',
                                fontSize: 18,
                                onPressed: () {
                                  submitSelfie();
                                },
                              ),
                              SizedBox(height: 20),
                              WidgetButton(
                                text: 'Retake',
                                fontSize: 18,
                                isReverse: true,
                                onPressed: () async {
                                  final XFile? image = await ImagePicker()
                                      .pickImage(source: ImageSource.camera, preferredCameraDevice: CameraDevice.front);

                                  controller.setSelectedImage(image!);
                                },
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    selfieController.isLoading ? AppCommonFunction.commonCircular() : Container(),
                  ],
                );
        },
      ),
    );
  }

  submitSelfie() async {
    List<int> imageBytes = io.File(selfieController.selectedImage!.path).readAsBytesSync();
    String base64Image = base64Encode(imageBytes);

    if (await checkInternet()) {
      selfieController
          .submitSelfieApi(
        base64Image: base64Image,
        eventId: PreferenceHelper().getEventId(),
      )
          .then((value) {
        if (value.data!.message == "Selfie Uploaded SuccessFully") {
          OkToastMessage.successWidget(
            "Selfie Uploaded Successfully",
          );
          PreferenceHelper().saveIsSelfieUploaded(true);
          Get.offAll(DashboardScreen());
        }
      });
    } else {
      OkToastMessage.showErrorOkToast(
        Strings.checkInternet,
        position: ToastPosition.bottom,
      );
    }
  }
}
