
import 'dart:convert';

CheckPlanAccessData dataFromJson(String str) => CheckPlanAccessData.fromJson(json.decode(str));
String dataToJson(CheckPlanAccessData data) => json.encode(data.toJson());
class CheckPlanAccessData {
  CheckPlanAccessData({
      bool? status,
    }){
    _status = status;
}

  CheckPlanAccessData.fromJson(dynamic json) {

    _status = json['canProceed'];
  }

  bool? _status;

  bool? get status => _status;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['canProceed'] = _status;
    return map;
  }
}