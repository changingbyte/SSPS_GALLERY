// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:oktoast/oktoast.dart';
import 'package:overlay_support/overlay_support.dart';
import 'package:ssps_gallery/helper/PreferenceHelper.dart';
import 'package:ssps_gallery/ui/on_boarding/SplashScreen.dart';
import 'package:ssps_gallery/utils/ScrollGlowRemove.dart';
import 'package:ssps_gallery/utils/alice_ref.dart';
import 'package:flutter/material.dart';
import 'package:workmanager/workmanager.dart';

import 'controllers/WorkManagerController.dart';
void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  //await Firebase.initializeApp();
  Workmanager().initialize(callbackDispatcher, isInDebugMode: false);
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    PreferenceHelper.init();
    return OverlaySupport.global(
      child: OKToast(
        child: GetMaterialApp(
          scrollBehavior: ScrollGlowRemove(),
          title: 'The Event Gallery',
          debugShowCheckedModeBanner: false,
          navigatorKey: aliceRef.getNavigatorKey(),
          home: SplashScreen(),
        ),
      ),
    );
  }


}
