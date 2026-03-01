class Photos {
  dynamic id;
  String? photo;

  Photos({
    this.id,
    this.photo,
  });

  Photos.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    photo = json['photo'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['photo'] = photo;
    return map;
  }
}
