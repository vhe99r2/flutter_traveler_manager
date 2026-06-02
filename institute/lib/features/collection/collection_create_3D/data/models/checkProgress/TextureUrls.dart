import 'dart:convert';

TextureUrls textureUrlsFromJson(String str) => TextureUrls.fromJson(json.decode(str));
String textureUrlsToJson(TextureUrls data) => json.encode(data.toJson());
class TextureUrls {
  TextureUrls({
      String? baseColor,}){
    _baseColor = baseColor;
}

  TextureUrls.fromJson(dynamic json) {
    _baseColor = json['base_color'];
  }
  String? _baseColor;

  String? get baseColor => _baseColor;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['base_color'] = _baseColor;
    return map;
  }

}