class TaxConstants {
  // VAT Rates
  static const double standardVatRate = 0.20;
  static const double reducedVatRate = 0.05;
  static const double zeroVatRate = 0.00;

  // Thresholds
  static const double vatRegistrationThreshold = 85000.0;

  // HMRC Expense Categories (24 standard categories for UK sole traders/SMEs)
  static const List<Map<String, String>> hmrcExpenseCategories = [
    {'name': 'Cost of Goods Sold', 'hmrcClassification': 'Costs of goods bought for resale or goods used'},
    {'name': 'Materials', 'hmrcClassification': 'Costs of goods bought for resale or goods used'},
    {'name': 'Wages, Salaries & Staff Costs', 'hmrcClassification': 'Wages, salaries and other staff costs'},
    {'name': 'Subcontractors', 'hmrcClassification': 'Wages, salaries and other staff costs'},
    {'name': 'Rent', 'hmrcClassification': 'Rent, rates, power and insurance costs'},
    {'name': 'Rates', 'hmrcClassification': 'Rent, rates, power and insurance costs'},
    {'name': 'Power (Electricity/Gas)', 'hmrcClassification': 'Rent, rates, power and insurance costs'},
    {'name': 'Property Insurance', 'hmrcClassification': 'Rent, rates, power and insurance costs'},
    {'name': 'Repairs & Maintenance', 'hmrcClassification': 'Repairs and maintenance of property and equipment'},
    {'name': 'Phone, Fax, Stationery', 'hmrcClassification': 'Phone, fax, stationery and other office costs'},
    {'name': 'Advertising', 'hmrcClassification': 'Advertising and business entertainment costs'},
    {'name': 'Business Entertainment', 'hmrcClassification': 'Advertising and business entertainment costs'},
    {'name': 'Interest on Bank Help', 'hmrcClassification': 'Interest on bank and other loans'},
    {'name': 'Bank/Credit Card Fees', 'hmrcClassification': 'Bank, credit card and other financial charges'},
    {'name': 'Irrecoverable Debts', 'hmrcClassification': 'Irrecoverable debts written off'},
    {'name': 'Accountancy/Legal', 'hmrcClassification': 'Accountancy, legal and other professional fees'},
    {'name': 'Depreciation', 'hmrcClassification': 'Depreciation and loss/profit on sale of assets'},
    {'name': 'Vehicle Running Costs', 'hmrcClassification': 'Car, van and travel expenses'},
    {'name': 'Travel/Accommodation', 'hmrcClassification': 'Car, van and travel expenses'},
    {'name': 'Clothing', 'hmrcClassification': 'Other business expenses'},
    {'name': 'Subscriptions/Memberships', 'hmrcClassification': 'Other business expenses'},
    {'name': 'Software/IT', 'hmrcClassification': 'Other business expenses'},
    {'name': 'Training', 'hmrcClassification': 'Other business expenses'},
    {'name': 'Other Expenses', 'hmrcClassification': 'Other business expenses'}
  ];
}
