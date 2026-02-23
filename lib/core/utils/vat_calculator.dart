enum VatTreatment { inclusive, exclusive, exempt, outsideScope }

class VatCalculator {
  static const double standardRate = 0.20; // 20%
  static const double reducedRate = 0.05; // 5%

  static Map<String, double> calculateVat(
    double amount,
    VatTreatment treatment, {
    double rate = standardRate,
  }) {
    double vat = 0.0;
    double net = amount;
    double gross = amount;

    switch (treatment) {
      case VatTreatment.inclusive:
        gross = amount;
        vat = amount - (amount / (1 + rate));
        net = amount - vat;
        break;
      case VatTreatment.exclusive:
        net = amount;
        vat = amount * rate;
        gross = amount + vat;
        break;
      case VatTreatment.exempt:
      case VatTreatment.outsideScope:
        net = amount;
        gross = amount;
        vat = 0.0;
        break;
    }

    return {'net': net, 'vat': vat, 'gross': gross};
  }
}
