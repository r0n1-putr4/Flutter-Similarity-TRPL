// To parse this JSON data, do
//
//     final similarityModel = similarityModelFromJson(jsonString);

import 'dart:convert';

SimilarityModel similarityModelFromJson(String str) => SimilarityModel.fromJson(json.decode(str));

String similarityModelToJson(SimilarityModel data) => json.encode(data.toJson());

class SimilarityModel {
  Similarity similarity;

  SimilarityModel({
    required this.similarity,
  });

  factory SimilarityModel.fromJson(Map<String, dynamic> json) => SimilarityModel(
    similarity: Similarity.fromJson(json["similarity"]),
  );

  Map<String, dynamic> toJson() => {
    "similarity": similarity.toJson(),
  };
}

class Similarity {
  String judulUsulan;
  String judulDb;
  String kataSama;
  int similarity;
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

