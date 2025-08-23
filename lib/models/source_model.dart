import 'package:hive_flutter/hive_flutter.dart';

part 'source_model.g.dart';

@HiveType(typeId: 2)
class SourceResponse {
  @HiveField(0)
  String? status;
  @HiveField(1)
  List<Source>? sources;

  SourceResponse({this.status, this.sources});

  factory SourceResponse.fromJson(Map<String, dynamic> json) {
    return SourceResponse(
      status: json['status'] ?? '',
      sources: (json['sources'] as List<dynamic>)
          .map((item) => Source.fromJson(item))
          .toList(),
    );
  }
}

@HiveType(typeId: 3)
class Source {
  @HiveField(0)
  String? id;
  @HiveField(1)
  String? name;
  @HiveField(2)
  String? description;
  @HiveField(3)
  String? url;
  @HiveField(4)
  String? category;
  @HiveField(5)
  String? language;
  @HiveField(6)
  String? country;

  Source({
    this.id,
    this.name,
    this.description,
    this.url,
    this.category,
    this.language,
    this.country,
  });

  factory Source.fromJson(Map<String, dynamic> json) {
    return Source(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      url: json['url'] ?? '',
      category: json['category'] ?? '',
      language: json['language'] ?? '',
      country: json['country'] ?? '',
    );
  }
}
