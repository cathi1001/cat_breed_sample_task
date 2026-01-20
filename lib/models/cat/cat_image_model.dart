import 'package:cat_breed/models/cat/cat_breed_model.dart';

class CatImageModel {
  final String? id;
  final String? url;
  final List<CatBreedModel?>? catBreed;

  CatImageModel({this.id, this.url, this.catBreed});

  static CatImageModel? fromJson(Map<String, dynamic> json) {
    return CatImageModel(
      id: json['id'],
      url: json['url'],
      catBreed:
          (json['breeds'] as List<dynamic>? ?? [])
              .map((e) => CatBreedModel.fromJson(e))
              .toList(),
    );
  }

  static List<CatImageModel> listFromJson(
    dynamic json, {
    bool growable = false,
  }) {
    final result = <CatImageModel>[];
    if (json is List && json.isNotEmpty) {
      for (final row in json) {
        final value = CatImageModel.fromJson(row);
        if (value != null) {
          result.add(value);
        }
      }
    }
    return result.toList(growable: growable);
  }
}
