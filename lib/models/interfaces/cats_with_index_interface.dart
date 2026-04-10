import 'package:cat_breed/models/interfaces/cat_with_image_interface.dart';

class CatsWithIndexInterface {
  final int? id;
  final String? catSectionName;
  final List<CatWithImageInterface>? cats;

  CatsWithIndexInterface({this.id, this.catSectionName, this.cats});
}
