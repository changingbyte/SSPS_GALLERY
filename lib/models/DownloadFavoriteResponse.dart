// To parse this JSON data, do
//
//     final downloadFavoriteResponse = downloadFavoriteResponseFromJson(jsonString);

import 'dart:convert';

DownloadFavoriteResponse downloadFavoriteResponseFromJson(String str) => DownloadFavoriteResponse.fromJson(json.decode(str));

String downloadFavoriteResponseToJson(DownloadFavoriteResponse data) => json.encode(data.toJson());

class DownloadFavoriteResponse {
  int? statusCode;
  DownloadFavoriteData? data;

  DownloadFavoriteResponse({
    this.statusCode,
    this.data,
  });

  factory DownloadFavoriteResponse.fromJson(Map<String, dynamic> json) => DownloadFavoriteResponse(
    statusCode: json["statusCode"],
    data: json["data"] == null ? null : DownloadFavoriteData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data?.toJson(),
  };
}

class DownloadFavoriteData {
  String? userId;
  String? fullname;
  bool? favourite;
  bool? downloaded;

  DownloadFavoriteData({
    this.userId,
    this.fullname,
    this.favourite,
    this.downloaded,
  });

  factory DownloadFavoriteData.fromJson(Map<String, dynamic> json) => DownloadFavoriteData(
    userId: json["user_id"],
    fullname: json["fullname"],
    favourite: json["favourite"],
    downloaded: json["downloaded"],
  );

  Map<String, dynamic> toJson() => {
    "user_id": userId,
    "fullname": fullname,
    "favourite": favourite,
    "downloaded": downloaded,
  };
}
