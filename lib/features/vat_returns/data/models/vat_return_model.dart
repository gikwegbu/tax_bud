import 'package:isar/isar.dart';

part 'vat_return_model.g.dart';

@collection
class VATReturnModel {
  Id id = Isar.autoIncrement;

  late int period; // 1, 2, 3, or 4 for quarters
  late String taxYear; // e.g., '2023/24'

  late double box1; // VAT due in this period on sales and other outputs
  late double
  box2; // VAT due in this period on acquisitions from other EU member states (if applicable)
  late double box3; // Total VAT due (Box 1 + Box 2)
  late double
  box4; // VAT reclaimed in this period on purchases and other inputs, (including acquisitions from the EU)
  late double
  box5; // Net VAT to pay to HMRC or reclaim (Difference between Box 3 and Box 4)
  late double
  box6; // Total value of sales and all other outputs excluding any VAT
  late double
  box7; // Total value of purchases and all other inputs excluding any VAT
  late double
  box8; // Total value of all supplies of goods and related costs, excluding any VAT, to other EU member states
  late double
  box9; // Total value of all acquisitions of goods and related costs, excluding any VAT, from other EU member states

  late String status; // 'Draft', 'Submitted'
  DateTime? submittedAt;
  String? pdfPath;
}
