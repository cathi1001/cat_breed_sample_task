import 'package:cat_breed/models/cat/cat_model.dart';

class CatWithImageInterface {
  final CatModel? catData;
  final String? imageUrl;

  CatWithImageInterface(this.catData, this.imageUrl);
}
