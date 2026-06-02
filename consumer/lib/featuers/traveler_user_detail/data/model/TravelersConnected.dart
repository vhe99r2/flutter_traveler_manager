import 'ConsumerDetails.dart';

/// id : 15
/// username : "sujal"
/// ConsumerDetails : [{"firstName":"ravi","lastName":"hfhc","profileImage":"1762346386053_38010bb069460376035fae8ac14ef3567751249b17d9f9ee8304fc3f2c4ee427.jpg"}]

class TravelersConnected {
  TravelersConnected({
      num? id, 
      String? username, 
      List<ConsumerDetails>? consumerDetails,}){
    _id = id;
    _username = username;
    _consumerDetails = consumerDetails;
}

  TravelersConnected.fromJson(dynamic json) {
    _id = json['id'];
    _username = json['username'];
    if (json['ConsumerDetails'] != null) {
      _consumerDetails = [];
      json['ConsumerDetails'].forEach((v) {
        _consumerDetails?.add(ConsumerDetails.fromJson(v));
      });
    }
  }
  num? _id;
  String? _username;
  List<ConsumerDetails>? _consumerDetails;
TravelersConnected copyWith({  num? id,
  String? username,
  List<ConsumerDetails>? consumerDetails,
}) => TravelersConnected(  id: id ?? _id,
  username: username ?? _username,
  consumerDetails: consumerDetails ?? _consumerDetails,
);
  num? get id => _id;
  String? get username => _username;
  List<ConsumerDetails>? get consumerDetails => _consumerDetails;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['username'] = _username;
    if (_consumerDetails != null) {
      map['ConsumerDetails'] = _consumerDetails?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}