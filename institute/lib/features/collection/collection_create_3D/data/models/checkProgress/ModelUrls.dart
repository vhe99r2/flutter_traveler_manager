import 'dart:convert';

ModelUrls modelUrlsFromJson(String str) => ModelUrls.fromJson(json.decode(str));
String modelUrlsToJson(ModelUrls data) => json.encode(data.toJson());
class ModelUrls {
  ModelUrls({
      String? glb, 
      String? fbx, 
      String? usdz,}){
    _glb = glb;
    _fbx = fbx;
    _usdz = usdz;
}

  ModelUrls.fromJson(dynamic json) {
    _glb = json['glb'];
    _fbx = json['fbx'];
    _usdz = json['usdz'];
  }
  String? _glb;
  String? _fbx;
  String? _usdz;

  String? get glb => _glb;
  String? get fbx => _fbx;
  String? get usdz => _usdz;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['glb'] = _glb;
    map['fbx'] = _fbx;
    map['usdz'] = _usdz;
    return map;
  }

}