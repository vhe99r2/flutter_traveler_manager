

class EncriptedSiteIdData {
  EncriptedSiteIdData({
     
      String? encriptedSiteId, 
     }){
    _encriptedSiteId = encriptedSiteId;
}

  EncriptedSiteIdData.fromJson(dynamic json) {
    _encriptedSiteId = json['encoded_site_id'];
  }
  String? _encriptedSiteId;

EncriptedSiteIdData copyWith({  String? encriptedSiteId,
}) => EncriptedSiteIdData(  encriptedSiteId: encriptedSiteId ?? _encriptedSiteId,
);
  String? get encriptedSiteId => _encriptedSiteId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['encoded_site_id'] = _encriptedSiteId;
    return map;
  }

}