import 'dart:convert';

OrganizationDetail organizationDetailFromJson(String str) => OrganizationDetail.fromJson(json.decode(str));
String organizationDetailToJson(OrganizationDetail data) => json.encode(data.toJson());
class OrganizationDetail {
  OrganizationDetail({
      String? companyName,}){
    _companyName = companyName;
}

  OrganizationDetail.fromJson(dynamic json) {
    _companyName = json['company_name'];
  }
  String? _companyName;

  String? get companyName => _companyName;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['company_name'] = _companyName;
    return map;
  }

}