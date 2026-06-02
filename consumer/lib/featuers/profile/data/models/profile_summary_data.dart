
class ProfileSummaryData {
  ProfileSummaryData({
      num? id, 
      String? firstName, 
      String? lastName,
      num? userId, 
      num? contactCountryCode, 
      String? contactNumber, 
      String? fcmIos, 
      String? fcmAndroid, 
      String? profileImage, 
      String? profileSummary,
      num? primaryUseOfAppId, 
      String? bannerImage, 
      String? countryName, 
      num? language,}){
    _id = id;
    _firstName = firstName;
    _lastName = lastName;
    _userId = userId;
    _contactCountryCode = contactCountryCode;
    _contactNumber = contactNumber;
    _fcmIos = fcmIos;
    _fcmAndroid = fcmAndroid;
    _profileImage = profileImage;
    _profileSummary = profileSummary;
    _primaryUseOfAppId = primaryUseOfAppId;
    _bannerImage = bannerImage;
    _countryName = countryName;
    _language = language;
}

  ProfileSummaryData.fromJson(dynamic json) {
    _id = json['id'];
    _firstName = json['firstName'];
    _lastName = json['lastName'];
    _userId = json['user_id'];
    _contactCountryCode = json['contact_country_code'];
    _contactNumber = json['contact_number'];
    _fcmIos = json['fcm_ios'];
    _fcmAndroid = json['fcm_android'];
    _profileImage = json['profileImage'];
    _profileSummary = json['profile_summary'];
    _primaryUseOfAppId = json['primaryUseOfAppId'];
    _bannerImage = json['bannerImage'];
    _countryName = json['country_name'];
    _language = json['language'];
  }
  num? _id;
  String? _firstName;
  String? _lastName;

  num? _userId;
  num? _contactCountryCode;
  String? _contactNumber;
  String? _fcmIos;
  String? _fcmAndroid;
  String? _profileImage;
  String? _profileSummary;


  num? _primaryUseOfAppId;
  String? _bannerImage;
  String? _countryName;
  num? _language;
  ProfileSummaryData copyWith({  num? id,
  String? firstName,
  String? lastName,
  num? userId,
  num? contactCountryCode,
  String? contactNumber,
  String? fcmIos,
  String? fcmAndroid,
  String? profileImage,
  String? profileSummary,


  num? primaryUseOfAppId,
  String? bannerImage,
  String? countryName,
  num? language,
}) => ProfileSummaryData(  id: id ?? _id,
  firstName: firstName ?? _firstName,
  lastName: lastName ?? _lastName,
  userId: userId ?? _userId,
  contactCountryCode: contactCountryCode ?? _contactCountryCode,
  contactNumber: contactNumber ?? _contactNumber,
  fcmIos: fcmIos ?? _fcmIos,
  fcmAndroid: fcmAndroid ?? _fcmAndroid,
  profileImage: profileImage ?? _profileImage,
  profileSummary: profileSummary ?? _profileSummary,
  primaryUseOfAppId: primaryUseOfAppId ?? _primaryUseOfAppId,
  bannerImage: bannerImage ?? _bannerImage,
  countryName: countryName ?? _countryName,
  language: language ?? _language,
);
  num? get id => _id;
  String? get firstName => _firstName;
  String? get lastName => _lastName;
  num? get userId => _userId;
  num? get contactCountryCode => _contactCountryCode;
  String? get contactNumber => _contactNumber;
  String? get fcmIos => _fcmIos;
  String? get fcmAndroid => _fcmAndroid;
  String? get profileImage => _profileImage;
  String? get profileSummary => _profileSummary;
  num? get primaryUseOfAppId => _primaryUseOfAppId;
  String? get bannerImage => _bannerImage;
  String? get countryName => _countryName;
  num? get language => _language;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['firstName'] = _firstName;
    map['lastName'] = _lastName;
    map['user_id'] = _userId;
    map['contact_country_code'] = _contactCountryCode;
    map['contact_number'] = _contactNumber;
    map['fcm_ios'] = _fcmIos;
    map['fcm_android'] = _fcmAndroid;
    map['profileImage'] = _profileImage;
    map['profile_summary'] = _profileSummary;
    map['primaryUseOfAppId'] = _primaryUseOfAppId;
    map['bannerImage'] = _bannerImage;
    map['country_name'] = _countryName;
    map['language'] = _language;
    return map;
  }

}