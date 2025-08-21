
class AuthModel {
  String? displayName;
  String? email;
  String? token;

  AuthModel({this.displayName, this.email, this.token});

  AuthModel.fromJson(Map<String, dynamic> json) {
    if(json["displayName"] is String) {
      displayName = json["displayName"];
    }
    if(json["email"] is String) {
      email = json["email"];
    }
    if(json["token"] is String) {
      token = json["token"];
    }
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> _data = <String, dynamic>{};
    _data["displayName"] = displayName;
    _data["email"] = email;
    _data["token"] = token;
    return _data;
  }
}