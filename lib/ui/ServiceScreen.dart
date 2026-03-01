import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/EventDetailsController.dart';
import '../controllers/ServiceController.dart';
import '../helper/PreferenceHelper.dart';
import '../utils/AppColors.dart';
import '../utils/AppStyle.dart';
import '../utils/open_whatsapp.dart';
import '../widgets/ServiceCard.dart';
import '../widgets/WidgetButton.dart';
import '../widgets/txt.dart';
import 'package:lottie/lottie.dart';

class SelectServicesPage extends StatefulWidget {
  SelectServicesPage({super.key});
  @override
  _SelectServicesPageState createState() => _SelectServicesPageState();
}

class _SelectServicesPageState extends State<SelectServicesPage> {
  final ServiceController serviceController = Get.put(ServiceController());
  final EventDetailsController eventDetailsController =   Get.put(EventDetailsController());

  @override
  void initState() {
    super.initState();
    serviceController.getServiceListApi();
    eventDetailsController.eventDetailsApi(eventName:PreferenceHelper().getEventId());

  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
          backgroundColor: Colors.white,
          title: Center(child: Txt('Services', color: primaryDarkColor, fontFamily: fontLeague  , fontSize: 35, fontWeight: FontWeight.bold),)
      ),

      body: GetBuilder<ServiceController>(
        builder: (controller) {
          if (!controller.isDataLoaded) {
            return Center(child: CircularProgressIndicator());
          }

          return Padding(
            padding: const EdgeInsets.all(16.0),
            child: controller.serviceList.length == 0 ? Center(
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
                            padding: const EdgeInsets.only(top: 30),
                            child: Lottie.asset('assets/animation/no_data_found.json',
                                frameRate: FrameRate.max),
                          ),
                        ],
                      ),
                    ),
                    WidgetButton(
                      text: 'Contact Us',
                      backgroundColor: primaryColor,
                      onPressed: () async {
                        OpenWhatsapp(number:eventDetailsController.eventDetailsResponse!.data!.created_by!);
                      },
                    ),
                  ],
                ),
              ),
            ) :
            ListView.builder(
              itemCount: controller.serviceList.length,
              itemBuilder: (context, index) {
                return ServiceCard(service: controller.serviceList[index],createdByNumber: eventDetailsController!.eventDetailsResponse!.data!.created_by!,);
              },
            ),
          );
        },
      ),
    );
  }
}
