import 'Photos.dart';

class ServiceResponse {
  int? id;
  String? name;
  String? description;
  String? basePrice;
  String? hourlyRate;
  String? serviceType;
  List<Photos>? photos;

  ServiceResponse({
    this.id,
    this.name,
    this.description,
    this.basePrice,
    this.hourlyRate,
    this.serviceType,
    this.photos,
  });

  ServiceResponse.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    description = json['description'];
    basePrice = json['base_price'];
    hourlyRate = json['hourly_rate'];
    serviceType = json['service_type'];
    if (json['photos'] != null) {
      photos = [];
      json['photos'].forEach((v) {
        photos!.add(Photos.fromJson(v));
      });
    }
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['description'] = description;
    map['base_price'] = basePrice;
    map['hourly_rate'] = hourlyRate;
    map['service_type'] = serviceType;
    if (photos != null) {
      map['photos'] = photos!.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
