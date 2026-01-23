class CateVoteModel {
  String imageId;
  int? subId;
  int value;

  CateVoteModel({required this.imageId, this.subId, required this.value});

  static CateVoteModel formJson(Map<String, dynamic> json) {
    return CateVoteModel(
      imageId: json['image_id'] as String,
      subId: json['sub_id'] as int?,
      value: json['value'] as int,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'image_id': imageId,
      if (subId != null) 'sub_id': subId,
      'value': value,
    };
  }
}
