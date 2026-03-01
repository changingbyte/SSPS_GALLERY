// To parse this JSON data, do
//
//     final selfieResponse = selfieResponseFromJson(jsonString);

import 'dart:convert';

SelfieResponse selfieResponseFromJson(String str) => SelfieResponse.fromJson(json.decode(str));

String selfieResponseToJson(SelfieResponse data) => json.encode(data.toJson());

class SelfieResponse {
  int? statusCode;
  Data? data;

  SelfieResponse({
    this.statusCode,
    this.data,
  });

  factory SelfieResponse.fromJson(Map<String, dynamic> json) => SelfieResponse(
    statusCode: json["statusCode"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data?.toJson(),
  };
}

class Data {
  String? message;

  Data({
    this.message,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    message: json["message"],
  );

  Map<String, dynamic> toJson() => {
    "message": message,
  };
}
