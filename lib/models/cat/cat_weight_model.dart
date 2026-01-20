class CatWeightModel {
  final String imperial;
  final String metric;

  CatWeightModel({required this.imperial, required this.metric});

  factory CatWeightModel.fromJson(Map<String, dynamic> json) {
    return CatWeightModel(
      imperial: json['imperial'] as String,
      metric: json['metric'] as String,
    );
  }

  @override
  String toString() => '$metric kg ($imperial lbs)';
}
