import 'dart:convert';

PlanAndUsageLicensesDataItems itemsFromJson(String str) =>
    PlanAndUsageLicensesDataItems.fromJson(json.decode(str));
String itemsToJson(PlanAndUsageLicensesDataItems data) =>
    json.encode(data.toJson());

class PlanAndUsageLicensesDataItems {
  PlanAndUsageLicensesDataItems({
    required this.id,
    required this.name,
  });

  int id;
  String name;

  factory PlanAndUsageLicensesDataItems.fromJson(Map<String, dynamic> json) =>
      PlanAndUsageLicensesDataItems(
        id: json["id"],
        name: json["name"] ?? "",
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "name": name,
      };
}
