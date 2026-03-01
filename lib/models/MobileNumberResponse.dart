// To parse this JSON data, do
//
//     final mobileNumberResponse = mobileNumberResponseFromJson(jsonString);

import 'dart:convert';

MobileNumberResponse mobileNumberResponseFromJson(String str) => MobileNumberResponse.fromJson(json.decode(str));

String mobileNumberResponseToJson(MobileNumberResponse data) => json.encode(data.toJson());

class MobileNumberResponse {
  String? name;
  String? mobile;
  String? authToken;
  String? otp;
  String? pin;
  bool? isAdmin;
  bool? isProfileCompleted;

  MobileNumberResponse({
    this.name,
    this.mobile,
    this.authToken,
    this.otp,
    this.isAdmin,
    this.isProfileCompleted,
    this.pin,
  });

  factory MobileNumberResponse.fromJson(Map<String, dynamic> json) => MobileNumberResponse(
    name: json["name"],
    mobile: json["mobile"],
    authToken: json["auth_token"],
    otp: json["otp"],
    pin: json["pin"],
    isAdmin: json["is_admin"],
    isProfileCompleted: json["is_profile_completed"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "mobile": mobile,
    "auth_token": authToken,
    "otp": otp,
    "is_admin": isAdmin,
    "is_profile_completed": isProfileCompleted,
    "pin":pin,
  };
}
