
class SubscriptionPlanPurchaseData {
  SubscriptionPlanPurchaseData({
      String? productId,}){
    _productId = productId;
}

  SubscriptionPlanPurchaseData.fromJson(dynamic json) {
    _productId = json['productId'];
  }
  String? _productId;
  SubscriptionPlanPurchaseData copyWith({  String? productId,
}) => SubscriptionPlanPurchaseData(  productId: productId ?? _productId,
);
  String? get productId => _productId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['productId'] = _productId;
    return map;
  }

}