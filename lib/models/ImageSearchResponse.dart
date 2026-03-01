// To parse this JSON data, do
//
//     final imageSearchResponse = imageSearchResponseFromJson(jsonString);

import 'dart:convert';

ImageSearchResponse imageSearchResponseFromJson(String str) => ImageSearchResponse.fromJson(json.decode(str));

String imageSearchResponseToJson(ImageSearchResponse data) => json.encode(data.toJson());

class ImageSearchResponse {
  int? statusCode;
  List<String>? tagList;
  List<ImageDatum>? data;
  bool? selfie_status;

  ImageSearchResponse({
    this.statusCode,
    this.tagList,
    this.data,
    this.selfie_status,
  });

  factory ImageSearchResponse.fromJson(Map<String, dynamic> json) => ImageSearchResponse(
      statusCode: json["statusCode"],
      tagList: json["tags_list"] == null ? [] : List<String>.from(json["tags_list"]!.map((x) => x)),
      data: json["data"] == null ? [] : List<ImageDatum>.from(json["data"]!.map((x) => ImageDatum.fromJson(x))),
      selfie_status: json["selfie_status"] ?? false
  );

  Map<String, dynamic> toJson() => {
    "statusCode": statusCode,
    "tags_list": tagList == null ? [] : List<String>.from(tagList!.map((x) => x)),
    "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
    "selfie_status" : selfie_status ?? false
  };
}

class ImageDatum {
  String? eventId;
  String? imageUrl;
  String? tag;
  double? expireTime;
  String? fullname;
  String? localPath;
  String? type;
  String? thumbnailUrl;
  Properties? properties;

  ImageDatum({
    this.eventId,
    this.imageUrl,
    this.tag,
    this.expireTime,
    this.fullname,
    this.localPath,
    this.type,
    this.thumbnailUrl,
    this.properties,
  });

  factory ImageDatum.fromJson(Map<String, dynamic> json) => ImageDatum(
    eventId: json["event_id"],
    imageUrl: json["image_url"],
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
  bool? myphoto; // ✅ New flag

  Properties({
    this.favourite,
    this.downloaded,
    this.restriction,
    this.myphoto, // ✅ Include in constructor
  });

  factory Properties.fromJson(Map<String, dynamic> json) => Properties(
    favourite: json["favourite"],
    downloaded: json["downloaded"],
    restriction: json["restriction"],
    myphoto: json["myphoto"], // ✅ From JSON
  );

  Map<String, dynamic> toJson() => {
    "favourite": favourite,
    "downloaded": downloaded,
    "restriction": restriction,
    "myphoto": myphoto, // ✅ To JSON
  };
}

