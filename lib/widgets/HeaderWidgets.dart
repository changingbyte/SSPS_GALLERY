import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:ssps_gallery/ui/on_boarding/SplashScreen.dart';
import 'package:ssps_gallery/widgets/Txt.dart';
import 'package:ssps_gallery/utils/AppColors.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';

import '../ui/on_boarding/MobileNumberScreen.dart';

class AppHeader extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox.shrink(),
          Padding(
            padding: const EdgeInsets.only(left: 30, top: 15),
            child: Column(
              children: [
                Txt(
                  "SSPSGALLERY",
                  fontSize: 20,
                  fontFamily: "Prata", // Use the correct font family name
                  fontWeight: FontWeight.w700,
                ),
                /*PreferenceHelper().getEventId().isEmpty
                    ? Container()
                    : Txt(
                        "#${PreferenceHelper().getEventId().toString()}",
                        fontSize: 15,
                        fontFamily: "League", // Use the correct font family name
                        decoration: TextDecoration.underline,
                        fontWeight: FontWeight.w400,
                      ),*/
              ],
            ),
          ),
          GestureDetector(
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => optionDialog(context),
              );
            },
            child: Padding(
              padding: const EdgeInsets.only(
                top: 10,
                right: 15,
              ),
              child: CircleAvatar(
                radius: 15,
                backgroundColor: Colors.transparent,
                backgroundImage: AssetImage("assets/logo/photo_phactory_logo.png"),
              ),
            ),
          ),
        ],
      ),
    );
  }

  optionDialog(BuildContext context) {
    return SimpleDialog(
      title: Text('Choose Option'),
      children: [
        SimpleDialogItem(
          icon: Icons.list,
          color: primaryColor,
          text: 'Change Event',
          onPressed: () {
            // Navigate to the event screen
          },
        ),
        Divider(),
        SimpleDialogItem(
          icon: Icons.qr_code_scanner,
          color: primaryColor,
          text: 'Change Selfie',
          onPressed: () {
            Navigator.of(context).pop();
            // Navigate to the selfie screen
          },
        ),
        Divider(),
        SimpleDialogItem(
          icon: Icons.logout,
          color: primaryColor,
          text: 'Logout',
          onPressed: () {
            Navigator.of(context).pop();
            PreferenceHelper().prefClear();
            PreferenceHelper().saveIsIntroVisited(true);
            PreferenceHelper().saveIsSelfieUploaded(false);
            Get.to(SplashScreen());
            // Navigate to the login screen
          },
        ),
      ],
    );
  }
}

class SimpleDialogItem extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String text;
  final VoidCallback onPressed;

  SimpleDialogItem({required this.icon, required this.color, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SimpleDialogOption(
      onPressed: onPressed,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Icon(icon, size: 36.0, color: color),
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 16.0),
            child: Txt(
              text,
              fontSize: 17,
              fontWeight: FontWeight.w400,
              fontFamily: "League", // Use the correct font family name
            ),
          ),
        ],
      ),
    );
  }
}
