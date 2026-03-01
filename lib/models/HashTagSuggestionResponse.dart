// To parse this JSON data, do
//
//     final hashTagSuggestionResponse = hashTagSuggestionResponseFromJson(jsonString);

import 'dart:convert';

HashTagSuggestionResponse hashTagSuggestionResponseFromJson(String str) => HashTagSuggestionResponse.fromJson(json.decode(str));

String hashTagSuggestionResponseToJson(HashTagSuggestionResponse data) => json.encode(data.toJson());

class HashTagSuggestionResponse {
  int? statusCode;
  String? message;
  List<Datum>? data;

  HashTagSuggestionResponse({
    this.statusCode,
    this.data,
    this.message,
  });

  factory HashTagSuggestionResponse.fromJson(Map<String, dynamic> json) => HashTagSuggestionResponse(
    statusCode: json["statusCode"],
    data: json["data"] == null ? [] : List<Datum>.from(json["data"]!.map((x) => Datum.fromJson(x))),
    message: json["message"] ?? "",
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "message": message,
  };
}

class Datum {
  String? eventId;
  int? images;
  double? lastUpdatedTime;
  String? status;
  bool? isPublished;
  Image? image;
  bool? published;
  String? date;
  String? title;
  String? venue;

  Datum({
    this.eventId,
    this.images,
    this.lastUpdatedTime,
    this.status,
    this.isPublished,
    this.image,
    this.published,
    this.date,
    this.title,
    this.venue,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    eventId: json["event_id"],
    images: json["images"],
    lastUpdatedTime: json["last_updated_time"]?.toDouble(),
    status: json["status"],
    isPublished: json["is_published"],
    image: json["image"] == null ? null : Image.fromJson(json["image"]),
    published: json["published"],
    date: json["date"],
    title: json["title"],
    venue: json["venue"],
  );

  Map<String, dynamic> toJson() => {
    "event_id": eventId,
    "images": images,
    "last_updated_time": lastUpdatedTime,
    "status": status,
    "is_published": isPublished,
    "image": image?.toJson(),
    "published": published,
    "date": date,
    "title": title,
    "venue": venue,
  };
}

class Image {
  String? eventId;
  String? imageUrl;
  String? key;
  String? tag;
  double? expireTime;
  String? fullname;
  String? localPath;
  String? type;
  String? thumbnailUrl;
  Properties? properties;

  Image({
    this.eventId,
    this.imageUrl,
    this.key,
    this.tag,
    this.expireTime,
    this.fullname,
    this.localPath,
    this.type,
    this.thumbnailUrl,
    this.properties,
  });

  factory Image.fromJson(Map<String, dynamic> json) => Image(
    eventId: json["event_id"],
    imageUrl: json["image_url"],
    key: json["key"],
    tag: json["tag"],
    expireTime: json["expire_time"]?.toDouble(),
    fullname: json["fullname"],
    localPath: json["local_path"],
    type: json["type"],
    thumbnailUrl: json["thumbnail_url"],
    properties: json["properties"] == null ? null : Properties.fromJson(json["properties"]),
  );

  Map<String, dynamic> toJson() => {
    "event_id": eventId,
    "image_url": imageUrl,
    "key": key,
    "tag": tag,
    "expire_time": expireTime,
    "fullname": fullname,
    "local_path": localPath,
    "type": type,
    "thumbnail_url": thumbnailUrl,
    "properties": properties?.toJson(),
  };
}

class Properties {
  bool? favourite;
  bool? downloaded;
  bool? restriction;

  Properties({
    this.favourite,
    this.downloaded,
    this.restriction,
  });

  factory Properties.fromJson(Map<String, dynamic> json) => Properties(
    favourite: json["favourite"],
    downloaded: json["downloaded"],
    restriction: json["restriction"],
  );

  Map<String, dynamic> toJson() => {
    "favourite": favourite,
    "downloaded": downloaded,
    "restriction": restriction,
  };
}
