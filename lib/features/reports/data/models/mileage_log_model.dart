import 'package:isar/isar.dart';

part 'mileage_log_model.g.dart';

@collection
class MileageLogModel {
  Id id = Isar.autoIncrement;

  late String fromLocation;
  late String toLocation;
  late double miles;
  late String purpose;
  late DateTime date;

  late double rateApplied; // e.g. 0.45 or 0.25
  late double calculatedAmount; // miles * rateApplied
}
