

import 'OrganizationPlanPayments.dart';

/// id : 2
/// name : "medium"
/// size : 2048
/// plan_details : "2048GB data storage data import Organization Dashboard 1 User License"
/// monthly_features : "Collection Management 10 images to 3D scans Visitor Site Creation 1 Indoor site with variations 1 Outdoor site with variations 40 Generated Images 20 Generated Videos (10 Seconds each)"
/// price : 20
/// currency : "usd"
/// created_at : "2025-09-03T10:58:34.162Z"
/// updated_at : "2026-02-16T13:25:35.034Z"
/// status : true
/// sites_count : 4
/// generated_images : 40
/// generated_videos : 20
/// objects_3d : 20
/// text_to_speech : 60
/// preview_period : null
/// OrganizationPlanPayments : [{"id":15,"user_id":3,"organization_detail_plan_id":2,"payment_intent_id":"2000001121222940","payment_status":"SUCCESS","payment_method":"APPLE_IAP","payment_invoice":"₹2499","created_at":"2026-02-16T09:41:46.529Z","updated_at":"2026-02-16T09:41:49.863Z","status":true,"start_date":"2026-02-13T08:09:55.000Z","end_date":"2026-02-13T08:14:55.000Z","is_active":true,"subscription_type":"RENEWAL","previous_plan_id":2}]
/// is_active : false

class OrganizationPlanAndUsageDetailData {
  OrganizationPlanAndUsageDetailData({
      int? id,
      String? name, 
      int? size,
      String? planDetails, 
      String? monthlyFeatures, 
      num? price, 
      String? currency, 
      String? createdAt, 
      String? updatedAt, 
      bool? status, 
      num? sitesCount, 
      num? generatedImages, 
      num? generatedVideos, 
      num? objects3d, 
      num? textToSpeech, 
      dynamic previewPeriod, 
      List<OrganizationPlanPayments>? organizationPlanPayments, 
      bool? isActive,}){
    _id = id;
    _name = name;
    _size = size;
    _planDetails = planDetails;
    _monthlyFeatures = monthlyFeatures;
    _price = price;
    _currency = currency;
    _createdAt = createdAt;
    _updatedAt = updatedAt;
    _status = status;
    _sitesCount = sitesCount;
    _generatedImages = generatedImages;
    _generatedVideos = generatedVideos;
    _objects3d = objects3d;
    _textToSpeech = textToSpeech;
    _previewPeriod = previewPeriod;
    _organizationPlanPayments = organizationPlanPayments;
    _isActive = isActive;
}

  OrganizationPlanAndUsageDetailData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _size = json['size'];
    _planDetails = json['plan_details'];
    _monthlyFeatures = json['monthly_features'];
    _price = json['price'];
    _currency = json['currency'];
    _createdAt = json['created_at'];
    _updatedAt = json['updated_at'];
    _status = json['status'];
    _sitesCount = json['sites_count'];
    _generatedImages = json['generated_images'];
    _generatedVideos = json['generated_videos'];
    _objects3d = json['objects_3d'];
    _textToSpeech = json['text_to_speech'];
    _previewPeriod = json['preview_period'];
    if (json['OrganizationPlanPayments'] != null) {
      _organizationPlanPayments = [];
      json['OrganizationPlanPayments'].forEach((v) {
        _organizationPlanPayments?.add(OrganizationPlanPayments.fromJson(v));
      });
    }
    _isActive = json['is_active'];
  }
  int? _id;
  String? _name;
  int? _size;
  String? _planDetails;
  String? _monthlyFeatures;
  num? _price;
  String? _currency;
  String? _createdAt;
  String? _updatedAt;
  bool? _status;
  num? _sitesCount;
  num? _generatedImages;
  num? _generatedVideos;
  num? _objects3d;
  num? _textToSpeech;
  dynamic _previewPeriod;
  List<OrganizationPlanPayments>? _organizationPlanPayments;
  bool? _isActive;
  OrganizationPlanAndUsageDetailData copyWith({  int? id,
  String? name,
  int? size,
  String? planDetails,
  String? monthlyFeatures,
  num? price,
  String? currency,
  String? createdAt,
  String? updatedAt,
  bool? status,
  num? sitesCount,
  num? generatedImages,
  num? generatedVideos,
  num? objects3d,
  num? textToSpeech,
  dynamic previewPeriod,
  List<OrganizationPlanPayments>? organizationPlanPayments,
  bool? isActive,
}) => OrganizationPlanAndUsageDetailData(  id: id ?? _id,
  name: name ?? _name,
  size: size ?? _size,
  planDetails: planDetails ?? _planDetails,
  monthlyFeatures: monthlyFeatures ?? _monthlyFeatures,
  price: price ?? _price,
  currency: currency ?? _currency,
  createdAt: createdAt ?? _createdAt,
  updatedAt: updatedAt ?? _updatedAt,
  status: status ?? _status,
  sitesCount: sitesCount ?? _sitesCount,
  generatedImages: generatedImages ?? _generatedImages,
  generatedVideos: generatedVideos ?? _generatedVideos,
  objects3d: objects3d ?? _objects3d,
  textToSpeech: textToSpeech ?? _textToSpeech,
  previewPeriod: previewPeriod ?? _previewPeriod,
  organizationPlanPayments: organizationPlanPayments ?? _organizationPlanPayments,
  isActive: isActive ?? _isActive,
);
  int? get id => _id;
  String? get name => _name;
  int? get size => _size;
  String? get planDetails => _planDetails;
  String? get monthlyFeatures => _monthlyFeatures;
  num? get price => _price;
  String? get currency => _currency;
  String? get createdAt => _createdAt;
  String? get updatedAt => _updatedAt;
  bool? get status => _status;
  num? get sitesCount => _sitesCount;
  num? get generatedImages => _generatedImages;
  num? get generatedVideos => _generatedVideos;
  num? get objects3d => _objects3d;
  num? get textToSpeech => _textToSpeech;
  dynamic get previewPeriod => _previewPeriod;
  List<OrganizationPlanPayments>? get organizationPlanPayments => _organizationPlanPayments;
  bool? get isActive => _isActive;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['size'] = _size;
    map['plan_details'] = _planDetails;
    map['monthly_features'] = _monthlyFeatures;
    map['price'] = _price;
    map['currency'] = _currency;
    map['created_at'] = _createdAt;
    map['updated_at'] = _updatedAt;
    map['status'] = _status;
    map['sites_count'] = _sitesCount;
    map['generated_images'] = _generatedImages;
    map['generated_videos'] = _generatedVideos;
    map['objects_3d'] = _objects3d;
    map['text_to_speech'] = _textToSpeech;
    map['preview_period'] = _previewPeriod;
    if (_organizationPlanPayments != null) {
      map['OrganizationPlanPayments'] = _organizationPlanPayments?.map((v) => v.toJson()).toList();
    }
    map['is_active'] = _isActive;
    return map;
  }

}