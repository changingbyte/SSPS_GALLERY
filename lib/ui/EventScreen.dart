// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables, avoid_print

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:lottie/lottie.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';
import 'package:ssps_gallery/ui/DashboardScreen.dart';
import 'package:ssps_gallery/ui/EnterEventCodeScreen.dart';
import 'package:ssps_gallery/ui/on_boarding/MobileNumberScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppCommonFunction.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';
import 'package:ssps_gallery/widgets/WidgetButton.dart';
import 'package:ssps_gallery/widgets/black_divider.dart';
import '../controllers/HshTagController.dart';
import '../controllers/OnBoardingController.dart';
import '../utils/Strings.dart';
import '../utils/open_whatsapp.dart';
import '../utils/toast_message.dart';
import '../widgets/Txt.dart';

class EventScreen extends StatefulWidget {
  const EventScreen({Key? key}) : super(key: key);

  @override
  State<EventScreen> createState() => _EventScreenState();
}

class _EventScreenState extends State<EventScreen> {
  EventController hshTagController = Get.put(EventController());
  String hashTagText = "";
  List<String> suggestions = [];
  final TextEditingController _eventCodeController = TextEditingController();
  bool _isLoading = false;
  OnBoardingController onBoardingController = Get.put(OnBoardingController());


  @override
  void initState() {
    super.initState();
    getEvents();
  }

  Future<void> getEvents() async {
    if (await checkInternet()) {
      PreferenceHelper preferenceHelper = PreferenceHelper();
      final appResponseString = await preferenceHelper.getAppResponse();

      if (appResponseString == null) {
        await onBoardingController.getAppDetailsApi();
      }

      var response = await hshTagController.getEventApi();
      if (response.data != null && response.data!.isNotEmpty) {
        print("length :: ${response.data!.length}");
        if (response.data!.length == 1) {
          PreferenceHelper().saveEventId(response.data![0].eventId!);
          Get.off(DashboardScreen());
        } else {
          for (var element in response.data!) {
            print("SUGGEST---    $element");
            suggestions.add(element.eventId ?? "");
          }
        }
      } else {
        OkToastMessage.showSuccessOkToast(
          "Enter Event Code by clicking 'Enter Event Code'",
          position: ToastPosition.bottom,
        );
      }
    }
  }

  Future<void> _submitEventCode() async {
    String eventCode = _eventCodeController.text.trim();
    if (eventCode.isEmpty) {
      OkToastMessage.showErrorOkToast(
        "Please enter an event code.",
        position: ToastPosition.bottom,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    if (await checkInternet()) {
      var response = await hshTagController.getEventApi();
      if (response.data != null && response.data!.isNotEmpty) {
        bool eventExists = response.data!.any((event) => event.eventId == eventCode);
        if (eventExists) {
          PreferenceHelper().saveIsIntroVisited(true);
          PreferenceHelper().saveIsMobileVerified(true);
          PreferenceHelper().saveEventId(eventCode);
          Get.off(DashboardScreen());
        } else {
          showToast("Invalid event code. Please try again.", position: ToastPosition.bottom);
        }
      } else {
        OkToastMessage.showErrorOkToast(
          Strings.checkInternet,
          position: ToastPosition.bottom,
        );
      }
    } else {
      OkToastMessage.showErrorOkToast(
        Strings.checkInternet,
        position: ToastPosition.bottom,
      );
    }

    setState(() {
      _isLoading = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return Scaffold(
      backgroundColor: BG,
      appBar: AppBar(
        elevation: 0,
        toolbarHeight: 0,
        systemOverlayStyle: SystemUiOverlayStyle(
          statusBarColor: BG, // status bar color
          statusBarIconBrightness: Brightness.dark, // status bar icon color
        ),
      ),
      body: Container(
        height: size.height,
        width: size.width,
        decoration: bgImage(),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: GetBuilder<EventController>(
            builder: (controller) {
              return controller.isLoading
                  ? AppCommonFunction.commonCircular()
                  : (controller.hashTagSuggestionResponse.message?.toUpperCase() ?? "NO EVENT FOUND") ==
                  "NO EVENT FOUND"
                  ? Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(top: 10),
                              child: Lottie.asset('assets/animation/no_data_found.json',
                                  frameRate: FrameRate.max),
                            ),
                            Padding(
                              padding: EdgeInsets.only(top: 5, bottom: Get.height * 0.1),
                              child: Text(
                                "You are not registered to any event please contact the event Gallery or your event manager",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontFamily: fontLeague,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                      WidgetButton(
                        text: 'Enter Event Code',
                        backgroundColor: primaryColor,
                        onPressed: () {
                          Get.to(EnterEventCodeScreen());
                        },
                      ),

                      SizedBox(height: 20),
                      WidgetButton(
                        text: 'Contact us',
                        backgroundColor: primaryColor,
                        onPressed: () async {
                          OpenWhatsapp();
                        },
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 20, bottom: 40),
                        child: InkWell(
                          onTap: () {
                            Get.offAll(MobileNumberScreen());
                          },
                          child: Txt(
                            "Back to login",
                            fontSize: 18,
                            fontFamily: fontLeague,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              )
                  : Column(
                children: [
                  Container(
                    alignment: Alignment.center,
                    padding: const EdgeInsets.only(top: 20),
                    child: Txt(
                      "Events",
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      height: 1.3,
                      fontFamily: fontPrata,
                    ),
                  ),
                  BlackDivider(),

                  WidgetButton(
                    text: 'Enter Event Code',
                    backgroundColor: primaryColor,
                    onPressed: () {
                      Get.to(EnterEventCodeScreen());
                    },
                  ),
                  SizedBox(height: 10,),
                  controller.hashTagSuggestionResponse.data!.isEmpty
                      ? Center(child: Text("No Events Found"))
                      : Expanded(
                    child: ListView.builder(
                      shrinkWrap: true,
                      itemCount: controller.hashTagSuggestionResponse.data?.length ?? 0,
                      itemBuilder: (context, index) {
                        return GestureDetector(
                          onTap: () {
                            PreferenceHelper().saveEventId(
                                controller.hashTagSuggestionResponse.data?[index].eventId ?? "");
                            onClickEvent(controller: controller);
                          },
                          child: Card(
                            elevation: 10,
                            margin: EdgeInsets.only(bottom: 20),
                            child: Stack(
                              alignment: Alignment.bottomCenter,
                              children: [
                                Image.network(
                                  controller.hashTagSuggestionResponse.data![index].image?.imageUrl ??
                                      "",
                                  errorBuilder: (context, error, stackTrace) {
                                    return Image.asset(
                                      "assets/logo/photo_phactory_logo.png",
                                      height: 160,
                                      width: Get.width,
                                    );
                                  },
                                ),
                                Container(
                                  height: 160,
                                  width: size.width,
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(
                                      begin: Alignment.topCenter,
                                      end: Alignment.bottomCenter,
                                      colors: [
                                        Colors.transparent,
                                        appBarColor.withOpacity(0.2),
                                        appBarColor.withOpacity(0.5),
                                      ],
                                    ),
                                  ),
                                ),
                                Container(
                                  alignment: Alignment.bottomCenter,
                                  padding: EdgeInsets.only(bottom: 8),
                                  child: Text(
                                      controller.hashTagSuggestionResponse.data![index].eventId ?? "",
                                      style: TextStyle(
                                          fontSize: 27,
                                          height: 1.3,
                                          color: white,
                                          letterSpacing: 1,
                                          fontWeight: FontWeight.bold,
                                          fontFamily: fontPrata)),
                                )
                              ],
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  onClickEvent({required EventController controller}) {
    Get.offAll(DashboardScreen());
  }
}
