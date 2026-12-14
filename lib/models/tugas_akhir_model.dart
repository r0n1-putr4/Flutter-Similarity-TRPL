// To parse this JSON data, do
//
//     final tugasAkhirModel = tugasAkhirModelFromJson(jsonString);

import 'dart:convert';

TugasAkhirModel tugasAkhirModelFromJson(String str) => TugasAkhirModel.fromJson(json.decode(str));

String tugasAkhirModelToJson(TugasAkhirModel data) => json.encode(data.toJson());

class TugasAkhirModel {
  bool status;
  List<ListJudulTa> listJudulTa;

  TugasAkhirModel({
    required this.status,
    required this.listJudulTa,
  });

  factory TugasAkhirModel.fromJson(Map<String, dynamic> json) => TugasAkhirModel(
    status: json["status"],
    listJudulTa: List<ListJudulTa>.from(json["listJudulTA"].map((x) => ListJudulTa.fromJson(x))),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "listJudulTA": List<dynamic>.from(listJudulTa.map((x) => x.toJson())),
  };
}

class ListJudulTa {
  int id;
  String judul;
  String abstrak;
  String tahun;
  DateTime? createdAt;
  DateTime? updatedAt;

  ListJudulTa({
    required this.id,
    required this.judul,
    required this.abstrak,
    required this.tahun,
    required this.createdAt,
    required this.updatedAt,
  });

  factory ListJudulTa.fromJson(Map<String, dynamic> json) => ListJudulTa(
    id: json["id"],
    judul: json["judul"],
    abstrak: json["abstrak"],
    tahun: json["tahun"],
    createdAt: json["created_at"] == null ? null : DateTime.parse(json["created_at"]),
    updatedAt: json["updated_at"] == null ? null : DateTime.parse(json["updated_at"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "judul": judul,
    "abstrak": abstrak,
    "tahun": tahun,
    "created_at": createdAt?.toIso8601String(),
    "updated_at": updatedAt?.toIso8601String(),
  };
}

