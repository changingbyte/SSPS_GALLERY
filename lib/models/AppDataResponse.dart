import 'dart:convert';

AppData appDataFromJson(String str) => AppData.fromJson(json.decode(str));

String appDataToJson(AppData data) => json.encode(data.toJson());

class AppData {
  List<String>? introScreens;
  String? appGif;
  String? splashScreen;
  String? primaryColor;
  String? secondaryColor;
  String? pocApp;
  List<Map<String, String>>? portfolioData;
  List<String>? bannerImages;
  List<String>? filters;

  AppData({
    this.introScreens,
    this.appGif,
    this.splashScreen,
    this.primaryColor,
    this.secondaryColor,
    this.pocApp,
    this.portfolioData,
    this.bannerImages,
    this.filters,
  });

  factory AppData.fromJson(Map<String, dynamic> json) => AppData(
    introScreens: json["intro_screens"] != null
        ? List<String>.from(json["intro_screens"])
        : null,
    appGif: (json["app_gif"] != null && json["app_gif"].isNotEmpty)
        ? json["app_gif"]
        : "https://photoappchangingbyte.s3.ap-south-1.amazonaws.com/app/SSPSGALLERY/otp.gif",
    splashScreen: json["splash_screen"],
    primaryColor: (json["primaryColor"] != null && json["primaryColor"].isNotEmpty)
        ? json["primaryColor"]
        : "#000000", // Set default to black
    secondaryColor: (json["secondaryColor"] != null && json["secondaryColor"].isNotEmpty)
        ? json["secondaryColor"]
        : "#000000", // Set default to black
    pocApp: (json["poc_app"] != null && json["poc_app"].isNotEmpty)
        ? json["poc_app"]
        : "+919375715690", // Set default POC number
    portfolioData: json["portfolio_data"] != null
        ? List<Map<String, String>>.from(
        json["portfolio_data"].map((x) => Map<String, String>.from(x)))
        : null,
    bannerImages: json["banner_images"] != null
        ? List<String>.from(json["banner_images"])
        : null,
    filters: json["filters"] != null
        ? List<String>.from(json["filters"])
        : null,
  );

  Map<String, dynamic> toJson() => {
    "intro_screens": introScreens != null
        ? List<dynamic>.from(introScreens!)
        : null,
    "app_gif": appGif,
    "splash_screen": splashScreen,
    "primaryColor": primaryColor,
    "secondaryColor": secondaryColor,
    "poc_app": pocApp,
    "portfolio_data": portfolioData != null
        ? List<dynamic>.from(portfolioData!.map((x) => Map<String, dynamic>.from(x)))
        : null,
    "banner_images": bannerImages != null
        ? List<dynamic>.from(bannerImages!)
        : null,
    "filters": filters != null
        ? List<dynamic>.from(filters!)
        : null,
  };
}
