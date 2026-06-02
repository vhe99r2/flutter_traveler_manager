/// collection_size : 0
/// sites_size : 0
/// otherData_size : 0
/// unit : "MB"

class DataUsageDetail {
  DataUsageDetail({
      num? collectionSize, 
      num? sitesSize, 
      num? otherDataSize,
    num? totalSize,
    num? freeSize,
    num? usedSize,
    String? unit,}){
    _collectionSize = collectionSize;
    _sitesSize = sitesSize;
    _otherDataSize = otherDataSize;
    _totalSize=totalSize;
    _freeSize=freeSize;
    _usedSize=usedSize;
    _unit = unit;
}

  DataUsageDetail.fromJson(dynamic json) {
    _collectionSize = json['collection_size'];
    _sitesSize = json['sites_size'];
    _otherDataSize = json['otherData_size'];
    _freeSize=json['free_size'];
    _totalSize=json['total_size'];
    _usedSize=json['used_size'];
    _unit = json['unit'];
  }
  num? _collectionSize;
  num? _sitesSize;
  num? _otherDataSize;
  num? _totalSize;
  num? _freeSize;
  num? _usedSize;
  String? _unit;
  DataUsageDetail copyWith({  num? collectionSize,
  num? sitesSize,
  num? otherDataSize,
    num? totalSize,
    num? freeSize,
    num? usedSize,
  String? unit,
}) => DataUsageDetail(  collectionSize: collectionSize ?? _collectionSize,
  sitesSize: sitesSize ?? _sitesSize,
  otherDataSize: otherDataSize ?? _otherDataSize,
    totalSize: sitesSize ?? _totalSize,
    freeSize: otherDataSize ?? _freeSize,
    usedSize: usedSize??_usedSize,
  unit: unit ?? _unit,
);
  num? get collectionSize => _collectionSize;
  num? get sitesSize => _sitesSize;
  num? get otherDataSize => _otherDataSize;
  num? get totalSize => _totalSize;
  num? get freeSize => _freeSize;
  num? get usedSize=>_usedSize;
  String? get unit => _unit;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['collection_size'] = _collectionSize;
    map['sites_size'] = _sitesSize;
    map['otherData_size'] = _otherDataSize;
    map['total_size'] = _totalSize;
    map['free_size'] = _freeSize;
    map['used_size']=_usedSize;
    map['unit'] = _unit;
    return map;
  }

}