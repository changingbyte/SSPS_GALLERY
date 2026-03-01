// ignore_for_file: prefer_const_constructors, prefer_const_literals_to_create_immutables

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:ssps_gallery/controllers/EventDetailsController.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/utils/AppStyle.dart';

import '../helper/PreferenceHelper.dart';
import '../utils/AppCommonFunction.dart';

class EventDetailsScreen extends StatefulWidget {
  const EventDetailsScreen({Key? key}) : super(key: key);

  @override
  State<EventDetailsScreen> createState() => _EventDetailsScreenState();
}

class _EventDetailsScreenState extends State<EventDetailsScreen> {
  EventDetailsController eventDetailsController = Get.put(EventDetailsController());

  @override
  void initState() {
    super.initState();
    eventDetailsController.eventDetailsApi(eventName: PreferenceHelper().getEventId());
  }

  @override
  Widget build(BuildContext context) {
    Size size = MediaQuery.of(context).size;
    return SafeArea(
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Container(
          decoration: bgImage(),
          child: GetBuilder(
            builder: (EventDetailsController controller) {
              return controller.isLoading
                  ? AppCommonFunction.commonCircular()
                  : Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Stack(
                          children: [
                            Image.network(
                              //'assets/images/wed8.jpg',
                              controller.eventDetailsResponse.data!.image?.imageUrl! ?? "",
                              height: size.height / 1.7,
                              width: size.width,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) {
                                return Center(
                                  child: Image.asset(
                                    "assets/logo/photo_phactory_logo.png",
                                    //fit: BoxFit.cover,
                                    height: size.height / 1.7,
                                    width: Get.width,
                                  ),
                                );
                              },
                            ),
                            Container(
                              height: size.height / 1.7,
                              width: size.width,
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  end: Alignment.bottomCenter,
                                  begin: Alignment.topCenter,
                                  colors: [
                                    Colors.transparent,
                                    Colors.transparent,
                                    Colors.transparent,
                                    Colors.transparent,
                                    appBarColor,
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                        Expanded(
                          child: ScrollConfiguration(
                            behavior: ScrollGlow(),
                            child: SingleChildScrollView(
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Padding(
                                    padding: EdgeInsets.only(top: 15),
                                    child: Text(controller.eventDetailsResponse.data!.title ?? "",
                                        style: TextStyle(
                                            fontSize: 24,
                                            height: 1.3,
                                            letterSpacing: 1,
                                            fontWeight: FontWeight.w600,
                                            fontFamily: fontPrata)),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.only(top: 8, bottom: 8),
                                    child: Text(
                                      controller.eventDetailsResponse.data!.date ?? "",
                                      style: TextStyle(
                                          fontSize: 20,
                                          height: 1.3,
                                          letterSpacing: 0.3,
                                          fontWeight: FontWeight.w400,
                                          fontFamily: fontLeague),
                                      textScaleFactor: 1,
                                    ),
                                  ),
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(controller.eventDetailsResponse.data!.venue ?? "",
                                          style: TextStyle(
                                              fontSize: 20,
                                              height: 1.3,
                                              fontWeight: FontWeight.w400,
                                              fontFamily: fontLeague),
                                          textScaleFactor: 1),
                                    ],
                                  ),
                                ],
                              ),
                            ),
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
}

TextStyle myTextstyle(
    {Color textcolor = Colors.black, double fontSize = 30, FontWeight fontWeight = FontWeight.normal}) {
  return TextStyle(
    fontSize: fontSize,
    height: 1.3,
    fontWeight: fontWeight,
    color: textcolor,
  );
}
