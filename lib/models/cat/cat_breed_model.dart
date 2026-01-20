import 'package:cat_breed/models/cat/cat_weight_model.dart';

class CatBreedModel {
  final String? id;
  final String? name;
  final CatWeightModel? weight;
  final String? temperament;
  final String? origin;
  final String? countryCodes;
  final String? countryCode;
  final String? lifeSpan;
  final String? wikipediaUrl;

  CatBreedModel({
    this.id,
    this.weight,
    this.name,
    this.temperament,
    this.origin,
    this.countryCodes,
    this.countryCode,
    this.lifeSpan,
    this.wikipediaUrl,
  });

  static CatBreedModel? fromJson(Map<String, dynamic> json) {
    return CatBreedModel(
      id: json['id'],
      name: json['name'],
      weight: CatWeightModel.fromJson(json['weight'] as Map<String, dynamic>),
      temperament: json['temperament'],
      origin: json['origin'],
      countryCode: json['countryCode'],
      countryCodes: json['countryCodes'],
      lifeSpan: json['lifeSpan'],
      wikipediaUrl: json['wikipediaUrl'],
    );
  }

  static List<CatBreedModel> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CatBreedModel>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CatBreedModel.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}
