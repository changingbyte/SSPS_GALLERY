import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:ssps_gallery/ui/DashboardScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/widgets/WidgetButton.dart';
import 'package:ssps_gallery/widgets/Txt.dart';
import 'package:ssps_gallery/widgets/HeaderWidgets.dart';
import '../controllers/EventDetailsController.dart';
import '../helper/PreferenceHelper.dart';
import '../utils/AppCommonFunction.dart';
import '../utils/Strings.dart';
import '../utils/toast_message.dart';

class EnterEventCodeScreen extends StatefulWidget {
  @override
  _EnterEventCodeScreenState createState() => _EnterEventCodeScreenState();
}

class _EnterEventCodeScreenState extends State<EnterEventCodeScreen> {
  final TextEditingController _eventCodeController = TextEditingController();
  final EventDetailsController eventDetailsController = Get.put(EventDetailsController());
  bool _isLoading = false;

  Future<void> _submitEventCode() async {
    String eventCode = _eventCodeController.text.trim();
    if (eventCode.isEmpty) {
      OkToastMessage.showErrorOkToast(
        "Please enter an event code. ex. AYushWedsAnika",
        position: ToastPosition.bottom,
      );
      return;
    }

    setState(() {
      _isLoading = true;
    });

    if (await checkInternet()) {
      await eventDetailsController.eventDetailsApi(
        eventName: eventCode,
      );

      bool eventExists = eventDetailsController.EventFound ;
      if (eventExists) {
        PreferenceHelper().saveIsSelfieUploaded(true);
        PreferenceHelper().saveEventId(eventCode);
        Get.off(DashboardScreen());
      } else {
        OkToastMessage.showErrorOkToast(
          "Invalid event code. Please try again.",
          position: ToastPosition.bottom,
        );
      }
    }
    else {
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
    return Scaffold(
      appBar: AppBar(
        title: Txt(' ', fontSize: 20, fontWeight: FontWeight.w600),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            AppHeader(), // Include the app header
            SizedBox(height: 20),
            TextField(
              controller: _eventCodeController,
              decoration: InputDecoration(
                hintText: "Enter your event code ex. AYushWedsAnika",
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            _isLoading
                ? CircularProgressIndicator()
                : WidgetButton(
              text: 'Submit',
              backgroundColor: primaryColor,
              onPressed: _submitEventCode,
            ),
          ],
        ),
      ),
    );
  }
}
