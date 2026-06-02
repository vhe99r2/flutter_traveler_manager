/// invitee_contact : "ravi28@yopmail.com"
/// user_type : "adult"
/// status : "pending"
/// source : "email"

class InviteSiteContactData {
  InviteSiteContactData({
    String? inviteeContact,
    String? userType,
    String? status,
    String? source,
  }) {
    _inviteeContact = inviteeContact;
    _userType = userType;
    _status = status;
    _source = source;
  }

  InviteSiteContactData.fromJson(dynamic json) {
    _inviteeContact = json['invitee_contact'];
    _userType = json['user_type'];
    _status = json['status'];
    _source = json['source'];
  }

  String? _inviteeContact;
  String? _userType;
  String? _status;
  String? _source;

  InviteSiteContactData copyWith({
    String? inviteeContact,
    String? userType,
    String? status,
    String? source,
  }) =>
      InviteSiteContactData(
        inviteeContact: inviteeContact ?? _inviteeContact,
        userType: userType ?? _userType,
        status: status ?? _status,
        source: source ?? _source,
      );

  String? get inviteeContact => _inviteeContact;
  String? get userType => _userType;
  String? get status => _status;
  String? get source => _source;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['invitee_contact'] = _inviteeContact;
    map['user_type'] = _userType;
    map['status'] = _status;
    map['source'] = _source;
    return map;
  }
}
