/// username : "ravi"

class User {
  User({
      String? username,}){
    _username = username;
}

  User.fromJson(dynamic json) {
    _username = json['username'];
  }
  String? _username;
User copyWith({  String? username,
}) => User(  username: username ?? _username,
);
  String? get username => _username;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['username'] = _username;
    return map;
  }

}