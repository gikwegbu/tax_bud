import 'package:isar/isar.dart';

part 'expense_model.g.dart';

@collection
class ExpenseModel {
  Id id = Isar.autoIncrement;

  late double amount; // Gross amount
  late double vatAmount;
  late String
  vatTreatment; // 'inclusive', 'exclusive', 'exempt', 'outsideScope'

  late int categoryId;
  int? supplierId;
  late String description;
  late DateTime date;

  String? receiptImagePath;

  late bool isBusiness;
  late bool isMileage;
}
