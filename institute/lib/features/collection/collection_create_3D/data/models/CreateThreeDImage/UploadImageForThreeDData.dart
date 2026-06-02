import 'dart:convert';

UploadImageForThreeDData dataFromJson(String str) => UploadImageForThreeDData.fromJson(json.decode(str));
String dataToJson(UploadImageForThreeDData data) => json.encode(data.toJson());
class UploadImageForThreeDData {
  UploadImageForThreeDData({
      String? taskId,}){
    _taskId = taskId;
}

  UploadImageForThreeDData.fromJson(dynamic json) {
    _taskId = json['taskId'];
  }
  String? _taskId;

  String? get taskId => _taskId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['taskId'] = _taskId;
    return map;
  }

}