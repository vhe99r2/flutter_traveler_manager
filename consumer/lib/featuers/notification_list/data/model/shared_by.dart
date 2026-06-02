

class SharedBy {
  SharedBy({
      String? name,
     bool? isOrganization,
      String? image,}){
    _name = name;
    _image = image;
    _isOrganization=isOrganization;
}

  SharedBy.fromJson(dynamic json) {
    _name = json['name'];
    _image = json['image'];
    _isOrganization=json['isOrganization'];
  }
  String? _name;
  bool? _isOrganization;
  String? _image;
SharedBy copyWith({  String? name,
  String? image,
}) => SharedBy(  name: name ?? _name,
  image: image ?? _image,
);
  String? get name => _name;
  String? get image => _image;
  bool? get isOrganization => _isOrganization;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = _name;
    map['image'] = _image;
    map['isOrganization']=_isOrganization;
    return map;
  }

}