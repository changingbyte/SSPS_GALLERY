

import 'dart:convert';

import 'package:ssps_gallery/models/ImageSearchResponse.dart';



EventDetailsResponse eventDetailsResponseFromJson(String str) => EventDetailsResponse.fromJson(json.decode(str));

String eventDetailsResponseToJson(EventDetailsResponse data) => json.encode(data.toJson());

class EventDetailsResponse {
  int? statusCode;
  Data? data;

  EventDetailsResponse({
    this.statusCode,
    this.data,
  });

  factory EventDetailsResponse.fromJson(Map<String, dynamic> json) => EventDetailsResponse(
    statusCode: json["statusCode"],
    data: json["data"] == null ? null : Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "data": data?.toJson(),
  };
}

class Data {
  String? eventId;
  int? images;
  double? lastUpdatedTime;
  String? status;
  bool? isPublished;
  ImageDatum? image;
  bool? published;
  String? date;
  String? title;
  String? venue;
  String? created_by;

  Data({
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
    this.created_by,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
      eventId: json["event_id"],
      images: json["images"],
      lastUpdatedTime: json["last_updated_time"]?.toDouble(),
      status: json["status"],
      isPublished: json["is_published"],
      image: json["image"] == null ? null : ImageDatum.fromJson(json["image"]),
      published: json["published"],
      date: json["date"],
      title: json["title"],
      venue: json["venue"],
      created_by: json["created_by"]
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
    "created_by": created_by,
  };
}

/*class Image {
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
}*/
