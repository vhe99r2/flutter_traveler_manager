import 'dart:ffi';

/// client_secret : "pi_3Qz6hCAiDbqGWPWk01Z0kwsw_secret_oGwgUv3vg5Y4glMNIJ82XWMcr"
/// country_code : "US"
/// display_name : "TMO"
/// amount : 5
/// type : "Standard"
/// adults : "2"
/// childrens : "1"


class GeneratePaymentData {
  GeneratePaymentData({
      String? clientSecret, 
      String? countryCode, 
      String? displayName, 
      num? amount,
      num? ticketId,
      String? type, 
      String? adults, 
      String? childrens,
     num? amountPerChild,
    num? amountPerAdult,
    num? totalChildAmount,
    num? totalAdultsAmount,
  }){
    _clientSecret = clientSecret;
    _countryCode = countryCode;
    _displayName = displayName;
    _amount = amount;
    _ticketId=ticketId;
    _type = type;
    _adults = adults;
    _childrens = childrens;
    _amountPerChild=amountPerChild;
    _amountPerAdult=amountPerAdult;
    _totalChildAmount=totalChildAmount;
    _totalAdultsAmount=totalAdultsAmount;
}

  GeneratePaymentData.fromJson(dynamic json) {
    _clientSecret = json['productId'];
    _countryCode = json['country_code'];
    _displayName = json['display_name'];
    _amount = json['amount'];
    _ticketId=json['ticketId'];
    _type = json['type'];
    _adults = json['adults'];
    _childrens = json['childrens'];
    _amountPerChild=json['amount_per_child'];
    _amountPerAdult=json['amount_per_adult'];
    _totalChildAmount=json['total_children_amount'];
    _totalAdultsAmount=json['total_adults_amount'];
  }
  String? _clientSecret;
  String? _countryCode;
  String? _displayName;
  num? _amount;
  num? _ticketId;
  String? _type;
  String? _adults;
  String? _childrens;
  num? _amountPerChild;
      num? _amountPerAdult;
  num? _totalChildAmount;
      num? _totalAdultsAmount;


  GeneratePaymentData copyWith({  String? clientSecret,
  String? countryCode,
  String? displayName,
  num? amount,
  num? ticketId,
  String? type,
  String? adults,
  String? childrens,
    num? amountPerChild,
    num? amountPerAdult,
    num? totalChildAmount,
    num? totalAdultsAmount
}) => GeneratePaymentData(  clientSecret: clientSecret ?? _clientSecret,
  countryCode: countryCode ?? _countryCode,
  displayName: displayName ?? _displayName,
  amount: amount ?? _amount,
  ticketId: ticketId ?? _ticketId,
  type: type ?? _type,
  adults: adults ?? _adults,
  childrens: childrens ?? _childrens,
    amountPerChild: amountPerChild??_amountPerChild,
    amountPerAdult: amountPerAdult??_amountPerAdult,
    totalAdultsAmount: totalAdultsAmount??_totalAdultsAmount,
    totalChildAmount: totalChildAmount??_totalChildAmount
);
  String? get clientSecret => _clientSecret;
  String? get countryCode => _countryCode;
  String? get displayName => _displayName;
  num? get amount => _amount;
  num? get ticketId => _ticketId;
  String? get type => _type;
  String? get adults => _adults;
  String? get childrens => _childrens;
  num? get amountPerChild => _amountPerChild;
  num? get amountPerAdult => _amountPerAdult;
  num? get totalAdultsAmount => _totalAdultsAmount;
  num? get totalChildAmount => _totalChildAmount;


  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['productId'] = _clientSecret;
    map['country_code'] = _countryCode;
    map['display_name'] = _displayName;
    map['amount'] = _amount;
    map['ticketId'] = _ticketId;
    map['type'] = _type;
    map['adults'] = _adults;
    map['childrens'] = _childrens;
    map['amount_per_child'] = _amountPerChild;
    map['amount_per_adult'] = _amountPerAdult;
    map['total_children_amount'] = _totalChildAmount;
    map['total_adults_amount'] = _totalAdultsAmount;
    return map;
  }
}

