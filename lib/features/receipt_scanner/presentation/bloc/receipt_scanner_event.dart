import 'package:equatable/equatable.dart';

abstract class ReceiptScannerEvent extends Equatable {
  const ReceiptScannerEvent();

  @override
  List<Object?> get props => [];
}

class CaptureReceipt extends ReceiptScannerEvent {}

class ExtractText extends ReceiptScannerEvent {
  final String imagePath;

  const ExtractText(this.imagePath);

  @override
  List<Object?> get props => [imagePath];
}

class ConfirmExtraction extends ReceiptScannerEvent {
  final double totalAmount;
  final double vatAmount;
  final String supplierName;
  final DateTime date;

  const ConfirmExtraction({
    required this.totalAmount,
    required this.vatAmount,
    required this.supplierName,
    required this.date,
  });

  @override
  List<Object?> get props => [totalAmount, vatAmount, supplierName, date];
}
