import 'ModelUrls.dart';
import 'TextureUrls.dart';
import 'dart:convert';

TaskData dataFromJson(String str) => TaskData.fromJson(json.decode(str));
String dataToJson(TaskData data) => json.encode(data.toJson());
class TaskData {
  TaskData({
      String? id, 
      String? name, 
      String? artStyle, 
      String? objectPrompt, 
      String? stylePrompt, 
      String? negativePrompt, 
      String? status, 
      num? createdAt, 
      num? progress, 
      num? startedAt, 
      num? finishedAt, 
      num? expiresAt, 
      dynamic taskError, 
      String? modelUrl, 
      ModelUrls? modelUrls, 
      String? thumbnailUrl, 
      List<TextureUrls>? textureUrls,}){
    _id = id;
    _name = name;
    _artStyle = artStyle;
    _objectPrompt = objectPrompt;
    _stylePrompt = stylePrompt;
    _negativePrompt = negativePrompt;
    _status = status;
    _createdAt = createdAt;
    _progress = progress;
    _startedAt = startedAt;
    _finishedAt = finishedAt;
    _expiresAt = expiresAt;
    _taskError = taskError;
    _modelUrl = modelUrl;
    _modelUrls = modelUrls;
    _thumbnailUrl = thumbnailUrl;
    _textureUrls = textureUrls;
}

  TaskData.fromJson(dynamic json) {
    _id = json['id'];
    _name = json['name'];
    _artStyle = json['art_style'];
    _objectPrompt = json['object_prompt'];
    _stylePrompt = json['style_prompt'];
    _negativePrompt = json['negative_prompt'];
    _status = json['status'];
    _createdAt = json['created_at'];
    _progress = json['progress'];
    _startedAt = json['started_at'];
    _finishedAt = json['finished_at'];
    _expiresAt = json['expires_at'];
    _taskError = json['task_error'];
    _modelUrl = json['model_url'];
    _modelUrls = json['model_urls'] != null ? ModelUrls.fromJson(json['model_urls']) : null;
    _thumbnailUrl = json['thumbnail_url'];
    if (json['texture_urls'] != null) {
      _textureUrls = [];
      json['texture_urls'].forEach((v) {
        _textureUrls?.add(TextureUrls.fromJson(v));
      });
    }
  }
  String? _id;
  String? _name;
  String? _artStyle;
  String? _objectPrompt;
  String? _stylePrompt;
  String? _negativePrompt;
  String? _status;
  num? _createdAt;
  num? _progress;
  num? _startedAt;
  num? _finishedAt;
  num? _expiresAt;
  dynamic _taskError;
  String? _modelUrl;
  ModelUrls? _modelUrls;
  String? _thumbnailUrl;
  List<TextureUrls>? _textureUrls;

  String? get id => _id;
  String? get name => _name;
  String? get artStyle => _artStyle;
  String? get objectPrompt => _objectPrompt;
  String? get stylePrompt => _stylePrompt;
  String? get negativePrompt => _negativePrompt;
  String? get status => _status;
  num? get createdAt => _createdAt;
  num? get progress => _progress;
  num? get startedAt => _startedAt;
  num? get finishedAt => _finishedAt;
  num? get expiresAt => _expiresAt;
  dynamic get taskError => _taskError;
  String? get modelUrl => _modelUrl;
  ModelUrls? get modelUrls => _modelUrls;
  String? get thumbnailUrl => _thumbnailUrl;
  List<TextureUrls>? get textureUrls => _textureUrls;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = _id;
    map['name'] = _name;
    map['art_style'] = _artStyle;
    map['object_prompt'] = _objectPrompt;
    map['style_prompt'] = _stylePrompt;
    map['negative_prompt'] = _negativePrompt;
    map['status'] = _status;
    map['created_at'] = _createdAt;
    map['progress'] = _progress;
    map['started_at'] = _startedAt;
    map['finished_at'] = _finishedAt;
    map['expires_at'] = _expiresAt;
    map['task_error'] = _taskError;
    map['model_url'] = _modelUrl;
    if (_modelUrls != null) {
      map['model_urls'] = _modelUrls?.toJson();
    }
    map['thumbnail_url'] = _thumbnailUrl;
    if (_textureUrls != null) {
      map['texture_urls'] = _textureUrls?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}