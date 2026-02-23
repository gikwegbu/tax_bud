import 'package:isar/isar.dart';

part 'supplier_model.g.dart';

@collection
class SupplierModel {
  Id id = Isar.autoIncrement;

  late String name;
  String? vatNumber;
  String? address;
}
