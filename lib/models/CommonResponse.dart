// To parse this JSON data, do
//
//     final commonResponse = commonResponseFromJson(jsonString);

import 'dart:convert';

CommonResponse commonResponseFromJson(String str) => CommonResponse.fromJson(json.decode(str));

String commonResponseToJson(CommonResponse data) => json.encode(data.toJson());

class CommonResponse {
  int? statusCode;
  String? data;

  CommonResponse({
    this.statusCode,
    this.data,
  });

  factory CommonResponse.fromJson(Map<String, dynamic> json) => CommonResponse(
    statusCode: json["statusCode"],
    data: json["data"],
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data,
  };
}
