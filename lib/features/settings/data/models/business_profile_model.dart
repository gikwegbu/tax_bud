import 'package:isar/isar.dart';

part 'business_profile_model.g.dart';

@collection
class BusinessProfileModel {
  Id id = Isar.autoIncrement;

  late String name;
  late String type; // 'Sole Trader', 'Limited', 'Partnership'

  late bool isVatRegistered;
  String? vatNumber;
  String? vatScheme; // 'Standard', 'Flat Rate', 'Cash Accounting'
  double? flatRatePercentage;

  late DateTime taxYearStart;
  double? defaultHourlyRate;
}
