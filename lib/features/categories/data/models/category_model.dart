import 'package:isar/isar.dart';

part 'category_model.g.dart';

@collection
class CategoryModel {
  Id id = Isar.autoIncrement;

  late String name;
  late String icon;
  late String color; // hex string e.g. '#00A86B'
  late String hmrcClassification;
  late bool isCustom;
}
