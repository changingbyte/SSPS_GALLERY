// To parse this JSON data, do
//
//     final favoriteListResponse = favoriteListResponseFromJson(jsonString);

import 'dart:convert';

import 'ImageSearchResponse.dart';

FavoriteListResponse favoriteListResponseFromJson(String str) => FavoriteListResponse.fromJson(json.decode(str));

String favoriteListResponseToJson(FavoriteListResponse data) => json.encode(data.toJson());

class FavoriteListResponse {
  int? statusCode;
  List<ImageDatum>? data;
  int? count;

  FavoriteListResponse({
    this.statusCode,
    this.data,
    this.count,
  });

  factory FavoriteListResponse.fromJson(Map<String, dynamic> json) => FavoriteListResponse(
    statusCode: json["statusCode"],
    data: json["data"] == null ? [] : List<ImageDatum>.from(json["data"]!.map((x) => ImageDatum.fromJson(x))),
    count: json["count"],
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "count": count,
  };
}


class FavoriteListDatum {
  String? eventId;
  String? imageUrl;
  double? expireTime;
  String? fullname;
  String? localPath;
  String? type;
  String? thumbnailUrl;
  String? key;

  FavoriteListDatum({
    this.eventId,
    this.imageUrl,
    this.expireTime,
    this.fullname,
    this.localPath,
    this.type,
    this.thumbnailUrl,
    this.key,
  });

  factory FavoriteListDatum.fromJson(Map<String, dynamic> json) => FavoriteListDatum(
    eventId: json["event_id"],
    imageUrl: json["image_url"],
    expireTime: json["expire_time"]?.toDouble(),
    fullname: json["fullname"],
    localPath: json["local_path"],
    type: json["type"],
    thumbnailUrl: json["thumbnail_url"],
    key: json["key"],
  );

  Map<String, dynamic> toJson() => {
    "event_id": eventId,
    "image_url": imageUrl,
    "expire_time": expireTime,
    "fullname": fullname,
    "local_path": localPath,
    "type": type,
    "thumbnail_url": thumbnailUrl,
    "key": key,
  };
}


