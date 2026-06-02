
class UserEmail {
  UserEmail({
      String? email,}){
    _email = email;
}

  UserEmail.fromJson(dynamic json) {
    _email = json['email'];
  }
  String? _email;
  UserEmail copyWith({  String? email,
}) => UserEmail(  email: email ?? _email,
);
  String? get email => _email;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['email'] = _email;
    return map;
  }

}