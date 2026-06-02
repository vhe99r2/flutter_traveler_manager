class SitePublishRequest {
  final int statusType;
  final int adultPrice;
  final int childPrice;
  final bool isFree;

  SitePublishRequest({
    required this.statusType,
    required this.adultPrice,
    required this.childPrice,
    required this.isFree,
  });

  Map<String, dynamic> toJson() {
    return {
      'status_type': statusType,
      'adult_price': adultPrice,
      'child_price': childPrice,
      'is_free': isFree,
    };
  }
}