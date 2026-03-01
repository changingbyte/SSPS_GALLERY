// To parse this JSON data, do
//
//     final albumListResponse = albumListResponseFromJson(jsonString);

import 'dart:convert';

import 'ImageSearchResponse.dart';

AlbumListResponse albumListResponseFromJson(String str) => AlbumListResponse.fromJson(json.decode(str));

String albumListResponseToJson(AlbumListResponse data) => json.encode(data.toJson());

class AlbumListResponse {
  int? statusCode;
  List<AlbumListDatum>? data;

  AlbumListResponse({
    this.statusCode,
    this.data,
  });

  factory AlbumListResponse.fromJson(Map<String, dynamic> json) => AlbumListResponse(
    statusCode: json["statusCode"],
    data: json["data"] == null ? [] : List<AlbumListDatum>.from(json["data"]!.map((x) => AlbumListDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
  };
}

class AlbumListDatum {
  String? albumName;
  String? eventId;
  List<ImageDatum>? photos;

  AlbumListDatum({
    this.albumName,
    this.eventId,
    this.photos,
  });

  factory AlbumListDatum.fromJson(Map<String, dynamic> json) => AlbumListDatum(
    albumName: json["albumName"],
    eventId: json["event_id"],
    photos: json["photos"] == null ? [] : List<ImageDatum>.from(json["photos"]!.map((x) => ImageDatum.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "albumName": albumName,
    "event_id": eventId,
    "photos": photos == null ? [] : List<dynamic>.from(photos!.map((x) => x.toJson())),
  };
}

/*class PhotoDatum {
  String? eventId;
  String? imageUrl;
  String? key;
  double? expireTime;
  String? fullname;
  String? localPath;
  String? type;
  String? thumbnailUrl;
  Properties? properties;

  PhotoDatum({
    this.eventId,
    this.imageUrl,
    this.key,
    this.expireTime,
    this.fullname,
    this.localPath,
    this.type,
    this.thumbnailUrl,
  });

  factory PhotoDatum.fromJson(Map<String, dynamic> json) => PhotoDatum(
    eventId: json["event_id"],
    imageUrl: json["image_url"],
    key: json["key"],
    expireTime: json["expire_time"]?.toDouble(),
    fullname: json["fullname"],
    localPath: json["local_path"],
    type: json["type"],
    thumbnailUrl: json["thumbnail_url"],
  );

  Map<String, dynamic> toJson() => {
    "event_id": eventId,
    "image_url": imageUrl,
    "key": key,
    "expire_time": expireTime,
    "fullname": fullname,
    "local_path": localPath,
    "type": type,
    "thumbnail_url": thumbnailUrl,
  };
}*/


