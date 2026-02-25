import 'package:equatable/equatable.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';

abstract class ReceiptScannerState extends Equatable {
  const ReceiptScannerState();

  @override
  List<Object?> get props => [];
}

class ReceiptScannerInitial extends ReceiptScannerState {}

class ReceiptScannerLoading extends ReceiptScannerState {}

class ReceiptExtracted extends ReceiptScannerState {
  final String imagePath;
  final double totalAmount;
  final double vatAmount;
  final String supplierName;
  final DateTime date;

  // Confidence scores [0.0 - 1.0]
  final double totalConfidence;
  final double vatConfidence;
  final double supplierConfidence;
  final double dateConfidence;

  const ReceiptExtracted({
    required this.imagePath,
    required this.totalAmount,
    required this.vatAmount,
    required this.supplierName,
    required this.date,
    required this.totalConfidence,
    required this.vatConfidence,
    required this.supplierConfidence,
    required this.dateConfidence,
  });

  @override
  List<Object?> get props => [
    imagePath,
    totalAmount,
    vatAmount,
    supplierName,
    date,
    totalConfidence,
    vatConfidence,
    supplierConfidence,
    dateConfidence,
  ];
}

class ReceiptConfirmed extends ReceiptScannerState {
  final ExpenseModel extractedExpense;

  const ReceiptConfirmed(this.extractedExpense);

  @override
  List<Object?> get props => [extractedExpense];
}

class ReceiptScannerError extends ReceiptScannerState {
  final String message;

  const ReceiptScannerError(this.message);

  @override
  List<Object?> get props => [message];
}
