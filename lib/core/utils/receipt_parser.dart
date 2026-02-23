class ReceiptParser {
  static Map<String, dynamic> extractData(String recognizedText) {
    String supplierName = 'Unknown Supplier';
    double totalAmount = 0.0;
    double vatAmount = 0.0;
    DateTime date = DateTime.now();

    final lines = recognizedText
        .split('\n')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();

    if (lines.isNotEmpty) {
      supplierName = lines.first;
    }

    // RegEx patterns
    final datePattern = RegExp(r'\b(\d{1,2})[/.-](\d{1,2})[/.-](\d{2,4})\b');
    final amountPattern = RegExp(
      r'(?:total|amount due|balance|sum)[^\d]*?(?:£|stg)?\s*(\d+\.\d{2})',
      caseSensitive: false,
    );
    final fallbackAmountPattern = RegExp(r'(?:£)?\s*(\d+\.\d{2})');
    final vatPattern = RegExp(
      r'(?:vat|tax)[^\d]*?(?:£)?\s*(\d+\.\d{2})',
      caseSensitive: false,
    );

    for (var line in lines) {
      // Find Date
      final dateMatch = datePattern.firstMatch(line);
      if (dateMatch != null) {
        try {
          final d = int.parse(dateMatch.group(1)!);
          final m = int.parse(dateMatch.group(2)!);
          final yStr = dateMatch.group(3)!;
          final y = yStr.length == 2 ? 2000 + int.parse(yStr) : int.parse(yStr);
          date = DateTime(y, m, d);
        } catch (_) {}
      }

      // Find Total Amount
      final amountMatch = amountPattern.firstMatch(line);
      if (amountMatch != null) {
        totalAmount = double.tryParse(amountMatch.group(1)!) ?? totalAmount;
      }

      // Find VAT Amount
      final vatMatch = vatPattern.firstMatch(line);
      if (vatMatch != null) {
        vatAmount = double.tryParse(vatMatch.group(1)!) ?? vatAmount;
      }
    }

    // Fallback amount parsing if keyword "Total" wasn't found
    if (totalAmount == 0.0) {
      List<double> allAmounts = [];
      for (var line in lines) {
        final matches = fallbackAmountPattern.allMatches(line);
        for (var m in matches) {
          final amt = double.tryParse(m.group(1)!);
          if (amt != null) allAmounts.add(amt);
        }
      }
      if (allAmounts.isNotEmpty) {
        // Assume maximum value found is the total
        totalAmount = allAmounts.reduce(
          (curr, next) => curr > next ? curr : next,
        );
      }
    }

    // Calculate confidences
    double totalConfidence = totalAmount > 0.0 ? 0.9 : 0.0;
    double vatConfidence = vatAmount > 0.0 ? 0.9 : 0.0;
    double dateConfidence =
        date.year != DateTime.now().year ||
            date.month != DateTime.now().month ||
            date.day != DateTime.now().day
        ? 0.8
        : 0.4;
    double supplierConfidence = supplierName != 'Unknown Supplier' ? 0.7 : 0.2;

    return {
      'supplierName': supplierName,
      'totalAmount': totalAmount,
      'vatAmount': vatAmount,
      'date': date,
      'supplierConfidence': supplierConfidence,
      'totalConfidence': totalConfidence,
      'vatConfidence': vatConfidence,
      'dateConfidence': dateConfidence,
    };
  }
}
