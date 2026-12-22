// To parse this JSON data, do
//
//     final loginModel = loginModelFromJson(jsonString);

import 'dart:convert';

LoginModel loginModelFromJson(String str) => LoginModel.fromJson(json.decode(str));

String loginModelToJson(LoginModel data) => json.encode(data.toJson());

class LoginModel {
  bool status;
  String message;
  DataUser? dataUser;

  LoginModel({
    required this.status,
    required this.message,
    this.dataUser,
  });

  factory LoginModel.fromJson(Map<String, dynamic> json) => LoginModel(
    status: json["status"],
    message: json["message"],
    dataUser: json["dataUser"] != null ? DataUser.fromJson(json["dataUser"]) : null,
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    if(dataUser != null)  "dataUser" : dataUser!.toJson(),
  };
}

class DataUser {
  int id;
  String name;
  String email;
  int is_admin;

  DataUser({
    required this.id,
    required this.name,
    required this.email,
    required this.is_admin
  });

  factory DataUser.fromJson(Map<String, dynamic> json) => DataUser(
    id: json["id"],
    name: json["name"],
    email: json["email"],
    is_admin: json["is_admin"],
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "name": name,
    "email": email,
    "is_admin": is_admin,
  };
}
