import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';

import 'package:taxbud/features/receipt_scanner/presentation/bloc/receipt_scanner_event.dart';
import 'package:taxbud/features/receipt_scanner/presentation/bloc/receipt_scanner_state.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';
import 'package:taxbud/core/utils/vat_calculator.dart';

@injectable
class ReceiptScannerBloc
    extends Bloc<ReceiptScannerEvent, ReceiptScannerState> {
  final ImagePicker _picker = ImagePicker();
  final TextRecognizer _textRecognizer = TextRecognizer(
    script: TextRecognitionScript.latin,
  );

  ReceiptScannerBloc() : super(ReceiptScannerInitial()) {
    on<CaptureReceipt>(_onCaptureReceipt);
    on<ExtractText>(_onExtractText);
    on<ConfirmExtraction>(_onConfirmExtraction);
  }

  Future<void> _onCaptureReceipt(
    CaptureReceipt event,
    Emitter<ReceiptScannerState> emit,
  ) async {
    try {
      final XFile? image = await _picker.pickImage(source: ImageSource.camera);
      if (image != null) {
        add(ExtractText(image.path));
      }
    } catch (e) {
      emit(ReceiptScannerError(e.toString()));
    }
  }

  Future<void> _onExtractText(
    ExtractText event,
    Emitter<ReceiptScannerState> emit,
  ) async {
    emit(ReceiptScannerLoading());
    try {
      final inputImage = InputImage.fromFilePath(event.imagePath);
      final RecognizedText recognizedText = await _textRecognizer.processImage(
        inputImage,
      );

      final text = recognizedText.text;

      // Extract details using Regex or string parsing.
      // Basic implementation for scaffold:
      final totalRegExp = RegExp(
        r'(?i)(?:total|amount|due|balance).*?£?(\d+\.\d{2})',
      );
      final vatRegExp = RegExp(r'(?i)(?:vat|tax).*?£?(\d+\.\d{2})');
      final dateRegExp = RegExp(r'(\d{2})[\/\-\.](\d{2})[\/\-\.](\d{4}|\d{2})');

      double? totalAmount;
      double? vatAmount;
      DateTime date = DateTime.now();
      String supplierName = "Unknown Supplier";

      // Simple first line for supplier
      if (recognizedText.blocks.isNotEmpty) {
        supplierName = recognizedText.blocks.first.text.split('\n').first;
      }

      final totalMatch = totalRegExp.firstMatch(text);
      if (totalMatch != null) {
        totalAmount = double.tryParse(totalMatch.group(1) ?? '');
      }

      final vatMatch = vatRegExp.firstMatch(text);
      if (vatMatch != null) {
        vatAmount = double.tryParse(vatMatch.group(1) ?? '');
      }

      final dateMatch = dateRegExp.firstMatch(text);
      if (dateMatch != null) {
        try {
          int day = int.parse(dateMatch.group(1)!);
          int month = int.parse(dateMatch.group(2)!);
          int year = int.parse(dateMatch.group(3)!);
          if (year < 100) year += 2000;
          date = DateTime(year, month, day);
        } catch (_) {}
      }

      // If no total found, mock it for now
      totalAmount ??= 0.0;

      // Auto-calculate vat if missing
      vatAmount ??= VatCalculator.calculateVat(
        totalAmount,
        VatTreatment.inclusive,
      )['vat'];

      // Simplistic confidence mock
      emit(
        ReceiptExtracted(
          imagePath: event.imagePath,
          totalAmount: totalAmount,
          vatAmount: vatAmount ?? 0.0,
          supplierName: supplierName,
          date: date,
          totalConfidence: totalMatch != null ? 0.9 : 0.3,
          vatConfidence: vatMatch != null ? 0.8 : 0.4,
          supplierConfidence: 0.7,
          dateConfidence: dateMatch != null ? 0.9 : 0.4,
        ),
      );
    } catch (e) {
      emit(ReceiptScannerError(e.toString()));
    }
  }

  void _onConfirmExtraction(
    ConfirmExtraction event,
    Emitter<ReceiptScannerState> emit,
  ) {
    if (state is ReceiptExtracted) {
      final current = state as ReceiptExtracted;
      final expense = ExpenseModel()
        ..amount = event.totalAmount
        ..vatAmount = event.vatAmount
        ..vatTreatment =
            'inclusive' // Default assumed
        ..categoryId =
            0 // Needs mapping
        ..description = 'Receipt from ${event.supplierName}'
        ..date = event.date
        ..receiptImagePath = current.imagePath
        ..isBusiness = true
        ..isMileage = false;

      emit(ReceiptConfirmed(expense));
    }
  }

  @override
  Future<void> close() {
    _textRecognizer.close();
    return super.close();
  }
}
