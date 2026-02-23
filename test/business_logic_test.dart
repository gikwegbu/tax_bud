import 'package:flutter_test/flutter_test.dart';
import 'package:taxbud/core/utils/vat_calculator.dart';
import 'package:taxbud/core/utils/receipt_parser.dart';

void main() {
  group('VAT Calculator Tests', () {
    test('Calculates inclusive VAT correctly', () {
      final result = VatCalculator.calculateVat(120.0, VatTreatment.inclusive);
      expect(result['gross'], 120.0);
      expect(result['vat'], 20.0);
      expect(result['net'], 100.0);
    });

    test('Calculates exclusive VAT correctly', () {
      final result = VatCalculator.calculateVat(100.0, VatTreatment.exclusive);
      expect(result['gross'], 120.0);
      expect(result['vat'], 20.0);
      expect(result['net'], 100.0);
    });

    test('Calculates exempt VAT correctly', () {
      final result = VatCalculator.calculateVat(100.0, VatTreatment.exempt);
      expect(result['gross'], 100.0);
      expect(result['vat'], 0.0);
      expect(result['net'], 100.0);
    });
  });

  group('Receipt Parser Tests', () {
    test('Extracts simple receipt data successfully', () {
      const text = '''
TEST SUPPLIER LTD
12/05/2023
Some item 1: £10.00
VAT: £2.00
TOTAL: £12.00
      ''';

      final result = ReceiptParser.extractData(text);
      expect(result['supplierName'], 'TEST SUPPLIER LTD');
      expect(result['date'], DateTime(2023, 5, 12));
      expect(result['totalAmount'], 12.00);
      expect(result['vatAmount'], 2.00);
    });

    test('Fallback mechanism for missing total', () {
      const text = '''
Costa Coffee
01/01/2024
Latte: £3.50
Croissant: £2.50
£6.00
      ''';

      final result = ReceiptParser.extractData(text);
      expect(result['supplierName'], 'Costa Coffee');
      expect(result['totalAmount'], 6.00);
    });
  });
}
