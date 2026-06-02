
import 'dart:convert';
import 'TeamMemberData.dart';

TeamMemberResponse teamMemberResponseFromJson(String str) => TeamMemberResponse.fromJson(json.decode(str));
String teamMemberResponseToJson(TeamMemberResponse data) => json.encode(data.toJson());
class TeamMemberResponse {
  TeamMemberResponse({
    TeamMemberData? data,}){
    _data = data;
}

  TeamMemberResponse.fromJson(dynamic json) {
    _data = json['data'] != null ? TeamMemberData.fromJson(json['data']) : null;
  }
  TeamMemberData? _data;

  TeamMemberData? get data => _data;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    if (_data != null) {
      map['data'] = _data?.toJson();
    }
    return map;
  }

}