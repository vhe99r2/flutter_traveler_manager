
import 'Meta.dart';
import 'license_subscription_data_items.dart';

/// items : [{"id":4,"referenceName":"1 Additional License","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_01"},{"id":15,"referenceName":"2 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_02"},{"id":26,"referenceName":"3 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_03"},{"id":37,"referenceName":"4 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_04"},{"id":48,"referenceName":"5 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_05"},{"id":5,"referenceName":"10 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_10"},{"id":6,"referenceName":"11 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_11"},{"id":7,"referenceName":"12 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_12"},{"id":8,"referenceName":"13 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_13"},{"id":9,"referenceName":"14 Additional Licenses","type":"AUTO_RENEWABLE_SUBSCRIPTION","productId":"CC_AL_14"}]
/// meta : {"totalItems":50,"totalPages":5,"currentPage":1}

class LicenseSubscrptionData {
  LicenseSubscrptionData({
      List<LicenseSubscriptionDataItems>? items,
      Meta? meta,
    int? userCount,
      String? activePlaneId,
    bool? isActive,
    String?endDate
  }){
    _items = items;
    _meta = meta;
    _activePlaneId=activePlaneId;
    _userCount=userCount;
    _isActive=isActive;
    _endDate=endDate;


}

  LicenseSubscrptionData.fromJson(dynamic json) {
    if (json['items'] != null) {
      _items = [];
      json['items'].forEach((v) {
        _items?.add(LicenseSubscriptionDataItems.fromJson(v));
      });
    }
    _activePlaneId=json['organization_license_plan_id'];
    _userCount=json['planUsers'];
    _isActive=json['is_active'];
    _endDate=json['end_date'];
    _meta = json['meta'] != null ? Meta.fromJson(json['meta']) : null;
  }
  List<LicenseSubscriptionDataItems>? _items;
  Meta? _meta;
  String? _activePlaneId;
  int? _userCount;
  bool? _isActive;
  String? _endDate;
  LicenseSubscrptionData copyWith({  List<LicenseSubscriptionDataItems>? items,
  Meta? meta,
  int? userCount,
  String? activePlaneId,

}) => LicenseSubscrptionData(  items: items ?? _items,
  meta: meta ?? _meta,
  userCount: userCount??_userCount,
  activePlaneId: activePlaneId??_activePlaneId,
    isActive: _isActive,
  endDate: _endDate,
);
  List<LicenseSubscriptionDataItems>? get items => _items;
  Meta? get meta => _meta;
  String? get activePlaneId => _activePlaneId;
  int? get userCount => _userCount;
  bool? get isActive => _isActive;
  String? get endDate => _endDate;



  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_items != null) {
      map['items'] = _items?.map((v) => v.toJson()).toList();
    }
    if (_meta != null) {
      map['meta'] = _meta?.toJson();
    }
    map['organization_license_plan_id']=_activePlaneId;
    map['planUsers']=_userCount;
    map['is_active']=_isActive;
    map['end_date']=_endDate;
    return map;
  }

}