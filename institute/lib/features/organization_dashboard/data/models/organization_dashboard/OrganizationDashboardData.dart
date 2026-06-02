    import 'ItemStatus.dart';
import 'ItemType.dart';
import 'RecentActivity.dart';
import 'dart:convert';

    OrganizationDashboardData dataFromJson(String str) => OrganizationDashboardData.fromJson(json.decode(str));
String dataToJson(OrganizationDashboardData data) => json.encode(data.toJson());
class OrganizationDashboardData {
  OrganizationDashboardData({
      num? collectionCount, 
      num? subCollectionCount, 
      num? tmoSiteCount, 
      num? tmoSiteViewerCount,
      num? avgSiteRatings,
      List<ItemsByEntity>? itemsByEntity,
      List<ItemType>? itemType,
      List<RecentActivity>? recentActivity,
      Map<String, dynamic>? collectionGraphData,
      Map<String, dynamic>? subCollectionGraphData,
      Map<String, dynamic>? visitorsGraphData,}){
    _collectionCount = collectionCount;
    _subCollectionCount = subCollectionCount;
    _tmoSiteCount = tmoSiteCount;
    _avgSiteRatings = avgSiteRatings;
    _tmoSiteViewerCount = tmoSiteViewerCount;
    _itemsByEntity = itemsByEntity;
    _itemType = itemType;
    _recentActivity = recentActivity;
    _collectionGraphData = collectionGraphData;
    _subCollectionGraphData = subCollectionGraphData;
    _visitorsGraphData = visitorsGraphData;
}

  OrganizationDashboardData.fromJson(dynamic json) {
    _collectionCount = json['collectionCount'];
    _subCollectionCount = json['subCollectionCount'];
    _tmoSiteCount = json['tmoSiteCount'];
    _tmoSiteViewerCount = json['tmoSiteViewerCount'];
    _avgSiteRatings = json['avgSiteRatings']?.toDouble();
    if (json['itemsByEntity'] != null) {
      _itemsByEntity = [];
      json['itemsByEntity'].forEach((v) {
        _itemsByEntity?.add(ItemsByEntity.fromJson(v));
      });
    }
    if (json['itemType'] != null) {
      _itemType = [];
      json['itemType'].forEach((v) {
        _itemType?.add(ItemType.fromJson(v));
      });
    }
    if (json['recentActivity'] != null) {
      _recentActivity = [];
      json['recentActivity'].forEach((v) {
        _recentActivity?.add(RecentActivity.fromJson(v));
      });
    }
    _collectionGraphData = json['collectionGraphData'] != null
        ? Map<String, dynamic>.from(json['collectionGraphData'])
        : null;

    _subCollectionGraphData = json['subCollectionGraphData'] != null
        ? Map<String, dynamic>.from(json['subCollectionGraphData'])
        : null;

    _visitorsGraphData = json['visitorsGraphData'] != null
        ? Map<String, dynamic>.from(json['visitorsGraphData'])
        : null;
  }
  num? _collectionCount;
  num? _subCollectionCount;
  num? _tmoSiteCount;
  num? _tmoSiteViewerCount;
  num? _avgSiteRatings;
  List<ItemsByEntity>? _itemsByEntity;
  List<ItemType>? _itemType;
  List<RecentActivity>? _recentActivity;
  Map<String, dynamic>? _collectionGraphData;
  Map<String, dynamic>? _subCollectionGraphData;
  Map<String, dynamic>? _visitorsGraphData;

  num? get collectionCount => _collectionCount;
  num? get subCollectionCount => _subCollectionCount;
  num? get tmoSiteCount => _tmoSiteCount;
  num? get avgSiteRatings => _avgSiteRatings;
  num? get tmoSiteViewerCount => _tmoSiteViewerCount;
  List<ItemsByEntity>? get itemStatus => _itemsByEntity;
  List<ItemType>? get itemType => _itemType;
  List<RecentActivity>? get recentActivity => _recentActivity;
  Map<String, dynamic>? get collectionGraphData => _collectionGraphData;
  Map<String, dynamic>? get subCollectionGraphData => _subCollectionGraphData;
  Map<String, dynamic>? get visitorsGraphData => _visitorsGraphData;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['collectionCount'] = _collectionCount;
    map['subCollectionCount'] = _subCollectionCount;
    map['tmoSiteCount'] = _tmoSiteCount;
    map['tmoSiteViewerCount'] = _tmoSiteViewerCount;
    map['avgSiteRatings'] = _avgSiteRatings;
    if (_itemsByEntity != null) {
      map['itemsByEntity'] = _itemsByEntity?.map((v) => v.toJson()).toList();
      print("line 74");
      print(map['itemsByEntity'] );
    }
    if (_itemType != null) {
      map['itemType'] = _itemType?.map((v) => v.toJson()).toList();
    }
    if (_recentActivity != null) {
      map['recentActivity'] = _recentActivity?.map((v) => v.toJson()).toList();
    }
    if (_collectionGraphData != null) {
      map['collectionGraphData'] = _collectionGraphData;
    }

    if (_subCollectionGraphData != null) {
      map['subCollectionGraphData'] = _subCollectionGraphData;
    }

    if (_visitorsGraphData != null) {
      map['visitorsGraphData'] = _visitorsGraphData;
    }
    return map;
  }

}