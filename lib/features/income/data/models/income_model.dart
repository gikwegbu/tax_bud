import 'package:isar/isar.dart';

part 'income_model.g.dart';

@collection
class IncomeModel {
  Id id = Isar.autoIncrement;

  late double amount;
  late double vatCollected;

  late int categoryId;
  late String clientName;
  String? invoiceRef;
  late String description;
  late DateTime date;

  late String paymentStatus; // 'Paid', 'Unpaid', 'Partial'
}
