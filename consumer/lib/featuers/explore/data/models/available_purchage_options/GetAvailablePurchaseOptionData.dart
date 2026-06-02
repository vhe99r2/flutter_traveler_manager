import '../../../../signup/data/models/Language/lang_model.dart';

/// is_standard_available : true
/// is_short_available : false

class Getavailablepurchaseoptiondata {
  Getavailablepurchaseoptiondata({
      bool? isStandardAvailable, 
      bool? isShortAvailable,
    List<LanguageDataItems>? items,}){
    _isStandardAvailable = isStandardAvailable;
    _isShortAvailable = isShortAvailable;
    _items = items;
}

  Getavailablepurchaseoptiondata.fromJson(dynamic json) {
    _isStandardAvailable = json['is_standard_available'];
    _isShortAvailable = json['is_short_available'];
    if (json['language_options'] != null) {
      _items = [];
      json['language_options'].forEach((v) {
        _items?.add(LanguageDataItems.fromJson(v));
      });
    }
  }
  bool? _isStandardAvailable;
  bool? _isShortAvailable;
  List<LanguageDataItems>? _items;

  Getavailablepurchaseoptiondata copyWith({  bool? isStandardAvailable,
  bool? isShortAvailable,
}) => Getavailablepurchaseoptiondata(  isStandardAvailable: isStandardAvailable ?? _isStandardAvailable,
  isShortAvailable: isShortAvailable ?? _isShortAvailable,
);
  bool? get isStandardAvailable => _isStandardAvailable;
  bool? get isShortAvailable => _isShortAvailable;
  List<LanguageDataItems>? get items => _items;
  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['is_standard_available'] = _isStandardAvailable;
    map['is_short_available'] = _isShortAvailable;
    if (_items != null) {
      map['language_options'] = _items?.map((v) => v.toJson()).toList();
    }
    return map;
  }

}