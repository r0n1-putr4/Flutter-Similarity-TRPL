// To parse this JSON data, do
//
//     final similarityModel = similarityModelFromJson(jsonString);

import 'dart:convert';

SimilarityModel similarityModelFromJson(String str) => SimilarityModel.fromJson(json.decode(str));

String similarityModelToJson(SimilarityModel data) => json.encode(data.toJson());

class SimilarityModel {
  bool status;
  String message;
  Similarity similarity;

  SimilarityModel({
    required this.status,
    required this.message,
    required this.similarity,
  });

  factory SimilarityModel.fromJson(Map<String, dynamic> json) => SimilarityModel(
    status: json["status"],
    message: json["message"],
    similarity: Similarity.fromJson(json["similarity"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "similarity": similarity.toJson(),
  };
}

class Similarity {
  String judulUsulan;
  String judulDb;
  String kataSama;
  double similarity;
  String level;

  Similarity({
    required this.judulUsulan,
    required this.judulDb,
    required this.kataSama,
    required this.similarity,
    required this.level,
  });

  factory Similarity.fromJson(Map<String, dynamic> json) => Similarity(
    judulUsulan: json["judul_usulan"],
    judulDb: json["judul_db"],
    kataSama: json["kata_sama"],
    similarity: json["similarity"],
    level: json["level"],
  );

  Map<String, dynamic> toJson() => {
    "judul_usulan": judulUsulan,
    "judul_db": judulDb,
    "kata_sama": kataSama,
    "similarity": similarity,
    "level": level,
  };
}
