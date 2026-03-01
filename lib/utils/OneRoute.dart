// 🎯 Dart imports:
import 'dart:io';

// 🐦 Flutter imports:
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:ssps_gallery/ui/on_boarding/IntroScreen.dart';
import 'package:ssps_gallery/ui/on_boarding/MobileNumberScreen.dart';
import 'package:ssps_gallery/ui/NoInternetScreen.dart';
import 'package:ssps_gallery/ui/on_boarding/SplashScreen.dart';
import 'package:ssps_gallery/utils/AppColors.dart';

class OneRoute {
  static const String splashScreen = "splash-screen";
  static const String walkthrough = "walkthrough-screen";
  static const String mobileNumber = "mobile-screen";
  static const String autoLogin = "auto-login";
  static const String otpScreen = "otp-screen";
  static const String userDetails = "user-details-screen";
  static const String disclaimer = "disclaimer-screen";
  static const String questionAssessment = "question-assessment-screen";
  static const String moneySignHomeScreen = "money-sign-home-screen";
  static const String progressScreen = "progress-screen";
  static const String moneysignBottomBar = "ms-bottom-bar";
  static const String preMsBottomBar = "pre-ms-bottom-bar"; // By default 0th screen of pre ms bottom bar
  static const String forYouScreen = "for-you-screen";
  static const String profileScreen = "profile-screen";
  static const String msGenerationScreen = "ms-generation-screen";
  static const String helpSupport = "help-support-screen";
  static const String settingsScreen = "settings-screen";
  static const String policiesAndAgreementsScreen = "policies-and-agreements-screen";
  static const String somethingWentWrong = "something-went-wrong-screen";
  static const String noInternet = "no-internet-screen";
  static const String magazineDetailsScreen = "magazine-details-screen";
  static const String accountDelete = "account-delete-screen";
  static const String authenticationScreen = "authentication-screen";
  static const String authDisclaimerScreen = "auth-disclaimer-screen";
  static const String calendlyWebview = "calendly-webview";
  static const String earlyAccessScreen = "early-access-screen";
  static const String membershipBenefitScreen = "membership-benefit-screen";
  static const String bookAppointmentScreen = "book-appointment-screen";
  static const String membershipProfileScreen = "membership-profile-screen";
  static const String statusTrackerScreen = "status-tracker-screen";
  static const String recommendedActionPlanScreen = "recommended-action-plan-screen";
  static const String urlPdfViewer = "url-pdf-viewer";
  static const String magazineScreen = "magazine-screen";
  static const String reportSynopsis = "report-synopsis";
  static const String learnMoreWebViewScreen = "learn-more-webview-screen";
  static const String policyWebView = "policy-webview";
  static const String policyUrlPdf = "policy-url-pdf";
  static const String sessionLogoutScreen = "session-expired-screen";
  static const String maintenanceScreen = "maintenance-screen";
  static const String emailVerificationScreen = "email-verification-screen";
  static const String memberOnboardingScreen = "member-onboarding-screen";
  static const String eSignWebViewScreen = "esign-webview-screen";
  static const String membershipIdGenerationScreen = "membership-id-generation-screen";
  static const String memberAgreementScreen = "member-agreement-screen";
  static const String deleteAccountScreen = "delete-account-screen";
  static const String fetchKycDetailLoaderScreen = "fetch-kyc-detail-loader-screen";
  static const String fetchPanDetailLoaderScreen = "fetch-pan-detail-loader-screen";

  ///Notifications Routes
  static String currentRouteName = "";
  static String bottomBarIndex = "";

  static dynamic generateRoutes(RouteSettings settings) {
    final args = settings.arguments;
    currentRouteName = settings.name ?? "";

    switch (settings.name) {
      case splashScreen:
        if (Platform.isIOS) {
          return CupertinoPageRoute(builder: (_) => const SplashScreen());
        } else {
          return MaterialPageRoute(builder: (_) => const SplashScreen());
        }
      case walkthrough:
        if (Platform.isIOS) {
          return CupertinoPageRoute(builder: (_) => const IntroScreen());
        } else {
          return MaterialPageRoute(builder: (_) => const IntroScreen());
        }
      case mobileNumber:
        if (Platform.isIOS) {
          return CupertinoPageRoute(builder: (_) => const MobileNumberScreen());
        } else {
          return MaterialPageRoute(builder: (_) => const MobileNumberScreen());
        }
      /*case otpScreen:
        if (Platform.isIOS) {
          return CupertinoPageRoute(builder: (_) => OtpScreen());
        } else {
          return MaterialPageRoute(builder: (_) => OtpScreen());
        }*/
      case noInternet:
        return MaterialPageRoute(builder: (_) => NoInternetScreen());
      default:
        return errorRoute();
    }
  }

  static Route<dynamic> errorRoute() {
    return CupertinoPageRoute(
      builder: (context) {
        return AlertDialog(
          backgroundColor: primaryColor,
          title: const Text("Error 404"),
          content: const Text("Some Problem Occurred...\nPlease Try Again"),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.of(context).pop();
              },
              child: const Text("OK"),
            ),
          ],
        );
      },
    );
  }
}
