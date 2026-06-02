import 'User.dart';
import 'TmoSites.dart';
import 'TravelersConnected.dart';

/// profileImage : "1756899603346_4ce16fd9e47ac98d009a6a3c5d81a3304b3bd403e97f2af1fad9860540193617.jpg"
/// profile_summary : "I love traveling, fitness, and exploring new cultures."
/// bannerImage : "1756899606981_b4fc96626036e1e054d648abeebe3009d8240bccb8df22403b6738c864f24921.jpg"
/// firstName : "ravi"
/// lastName : "shankar kumar"
/// country_name : "India"
/// user : {"username":"ravi"}
/// sitesVisitedCount : 18
/// totalTravelersCount : 1
/// tmoSites : [{"id":41,"photoAlbumName":"bhabat outdoor test","image_link":"collection/images/5/1757047001595-1000022750.png","location":"hfhf","album_location":0},{"id":40,"photoAlbumName":"bhabat outdoor site","image_link":"collection/images/7/1757393301070-1000000177.jpg","location":"hdh","album_location":0},{"id":39,"photoAlbumName":"bhabar indiv","image_link":"collection/images/9/1758104101286-1000000219.jpg","location":"hdh","album_location":1},{"id":9,"photoAlbumName":"child site","image_link":"collection/images/7/1757393301070-1000000177.jpg","location":"abc","album_location":1},{"id":21,"photoAlbumName":"ravi test indoor lc 68","image_link":"collection/images/9/1758104160794-1000000217.jpg","location":"hdh","album_location":1},{"id":28,"photoAlbumName":"site gif","image_link":"collection/images/10/1761797909668-1000030370.gif","location":"hdh","album_location":1},{"id":27,"photoAlbumName":"outdoor 66","image_link":"collection/images/9/1758104101286-1000000219.jpg","location":"bdh","album_location":0},{"id":22,"photoAlbumName":"outdoor 66","image_link":"collection/images/9/1758104101286-1000000219.jpg","location":"bdh","album_location":0},{"id":13,"photoAlbumName":"abc reg site 2","image_link":"collection/images/1/1756900262590-1000141816.jpg","location":"hs","album_location":2},{"id":19,"photoAlbumName":"hsys","image_link":"collection/images/8/1758103450973-1000000224.jpg","location":"hdh","album_location":2},{"id":26,"photoAlbumName":"test Qr 1","image_link":"collection/images/7/1757393395760-1000000176.jpg","location":"cgg","album_location":1},{"id":23,"photoAlbumName":"ravi","image_link":"collection/images/8/1758103450973-1000000224.jpg","location":"लोकेशन","album_location":1},{"id":18,"photoAlbumName":"Test tlgt","image_link":"collection/images/7/1757393301070-1000000177.jpg","location":"bdbhd","album_location":1},{"id":20,"photoAlbumName":"test ravi regin","image_link":"collection/images/7/1757393395760-1000000176.jpg","location":"hccg","album_location":2},{"id":7,"photoAlbumName":"QR sites","image_link":"collection/images/7/1757393301070-1000000177.jpg","location":"test","album_location":1},{"id":5,"photoAlbumName":"main site","image_link":"collection/images/1/1756900262590-1000141816.jpg","location":"abc","album_location":1},{"id":1,"photoAlbumName":"my first site","image_link":"collection/images/1/1756900262590-1000141816.jpg","location":"hxh","album_location":2},{"id":1,"photoAlbumName":"my first site","image_link":"collection/images/1/1756900262590-1000141816.jpg","location":"hxh","album_location":2}]
/// travelersConnected : [{"id":15,"username":"sujal","ConsumerDetails":[{"firstName":"ravi","lastName":"hfhc","profileImage":"1762346386053_38010bb069460376035fae8ac14ef3567751249b17d9f9ee8304fc3f2c4ee427.jpg"}]}]

class TrevelerUserData {
  TrevelerUserData({
      String? profileImage, 
      String? profileSummary, 
      String? bannerImage, 
      String? firstName, 
      String? lastName, 
      String? countryName, 
      User? user, 
      num? sitesVisitedCount, 
      num? totalTravelersCount, 
      List<TmoSites>? tmoSites, 
      List<TravelersConnected>? travelersConnected,}){
    _profileImage = profileImage;
    _profileSummary = profileSummary;
    _bannerImage = bannerImage;
    _firstName = firstName;
    _lastName = lastName;
    _countryName = countryName;
    _user = user;
    _sitesVisitedCount = sitesVisitedCount;
    _totalTravelersCount = totalTravelersCount;
    _tmoSites = tmoSites;
    _travelersConnected = travelersConnected;
}

  TrevelerUserData.fromJson(dynamic json) {
    _profileImage = json['profileImage'];
    _profileSummary = json['profile_summary'];
    _bannerImage = json['bannerImage'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _countryName = json['country_name'];
    _user = json['user'] != null ? User.fromJson(json['user']) : null;
    _sitesVisitedCount = json['sitesVisitedCount'];
    _totalTravelersCount = json['totalTravelersCount'];
    if (json['tmoSites'] != null) {
      _tmoSites = [];
      json['tmoSites'].forEach((v) {
        _tmoSites?.add(TmoSites.fromJson(v));
      });
    }
    if (json['travelersConnected'] != null) {
      _travelersConnected = [];
      json['travelersConnected'].forEach((v) {
        _travelersConnected?.add(TravelersConnected.fromJson(v));
      });
    }
  }
  String? _profileImage;
  String? _profileSummary;
  String? _bannerImage;
  String? _firstName;
  String? _lastName;
  String? _countryName;
  User? _user;
  num? _sitesVisitedCount;
  num? _totalTravelersCount;
  List<TmoSites>? _tmoSites;
  List<TravelersConnected>? _travelersConnected;
  TrevelerUserData copyWith({  String? profileImage,
  String? profileSummary,
  String? bannerImage,
  String? firstName,
  String? lastName,
  String? countryName,
  User? user,
  num? sitesVisitedCount,
  num? totalTravelersCount,
  List<TmoSites>? tmoSites,
  List<TravelersConnected>? travelersConnected,
}) => TrevelerUserData(  profileImage: profileImage ?? _profileImage,
  profileSummary: profileSummary ?? _profileSummary,
  bannerImage: bannerImage ?? _bannerImage,
  firstName: firstName ?? _firstName,
  lastName: lastName ?? _lastName,
  countryName: countryName ?? _countryName,
  user: user ?? _user,
  sitesVisitedCount: sitesVisitedCount ?? _sitesVisitedCount,
  totalTravelersCount: totalTravelersCount ?? _totalTravelersCount,
  tmoSites: tmoSites ?? _tmoSites,
  travelersConnected: travelersConnected ?? _travelersConnected,
);
  String? get profileImage => _profileImage;
  String? get profileSummary => _profileSummary;
  String? get bannerImage => _bannerImage;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  String? get countryName => _countryName;
  User? get user => _user;
  num? get sitesVisitedCount => _sitesVisitedCount;
  num? get totalTravelersCount => _totalTravelersCount;
  List<TmoSites>? get tmoSites => _tmoSites;
  List<TravelersConnected>? get travelersConnected => _travelersConnected;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['profileImage'] = _profileImage;
    map['profile_summary'] = _profileSummary;
    map['bannerImage'] = _bannerImage;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['country_name'] = _countryName;
    if (_user != null) {
      map['user'] = _user?.toJson();
    }
    map['sitesVisitedCount'] = _sitesVisitedCount;
    map['totalTravelersCount'] = _totalTravelersCount;
    if (_tmoSites != null) {
      map['tmoSites'] = _tmoSites?.map((v) => v.toJson()).toList();
    }
    if (_travelersConnected != null) {
      map['travelersConnected'] = _travelersConnected?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}