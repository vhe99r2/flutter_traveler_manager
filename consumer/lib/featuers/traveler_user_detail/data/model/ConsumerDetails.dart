/// firstName : "ravi"
/// lastName : "hfhc"
/// profileImage : "1762346386053_38010bb069460376035fae8ac14ef3567751249b17d9f9ee8304fc3f2c4ee427.jpg"

class ConsumerDetails {
  ConsumerDetails({
      String? firstName, 
      String? lastName, 
      String? profileImage,}){
    _firstName = firstName;
    _lastName = lastName;
    _profileImage = profileImage;
}

  ConsumerDetails.fromJson(dynamic json) {
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _profileImage = json['profileImage'];
  }
  String? _firstName;
  String? _lastName;
  String? _profileImage;
ConsumerDetails copyWith({  String? firstName,
  String? lastName,
  String? profileImage,
}) => ConsumerDetails(  firstName: firstName ?? _firstName,
  lastName: lastName ?? _lastName,
  profileImage: profileImage ?? _profileImage,
);
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get profileImage => _profileImage;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['profileImage'] = _profileImage;
    return map;
  }

}