class HmrcTaxYear {
  /// Returns the start date of the UK tax year for a given date
  /// UK Tax year runs from 6 April to 5 April the following year
  static DateTime getTaxYearStart(DateTime date) {
    if (date.month > 4 || (date.month == 4 && date.day >= 6)) {
      return DateTime(date.year, 4, 6);
    } else {
      return DateTime(date.year - 1, 4, 6);
    }
  }

  /// Returns the end date of the UK tax year for a given date
  static DateTime getTaxYearEnd(DateTime date) {
    final start = getTaxYearStart(date);
    return DateTime(start.year + 1, 4, 5, 23, 59, 59);
  }

  /// Formats the tax year as a string e.g., "2023/24"
  static String getTaxYearString(DateTime date) {
    final start = getTaxYearStart(date);
    final endYearShort = (start.year + 1).toString().substring(2);
    return '${start.year}/$endYearShort';
  }

  /// Returns the days remaining in the current tax year
  static int getDaysRemainingInTaxYear(DateTime date) {
    final end = getTaxYearEnd(date);
    return end.difference(date).inDays;
  }

  /// Returns the progress of the tax year as a double [0.0 - 1.0]
  static double getTaxYearProgress(DateTime date) {
    final start = getTaxYearStart(date);
    final end = getTaxYearEnd(date);
    final totalDays = end.difference(start).inDays + 1;
    final daysPassed = date.difference(start).inDays;

    // Ensure progress is clamped between 0.0 and 1.0
    double progress = daysPassed / totalDays;
    return progress.clamp(0.0, 1.0);
  }

  /// MTD standard VAT Quarters based on Tax Year (April - March)
  /// Q1: Apr, May, Jun
  /// Q2: Jul, Aug, Sep
  /// Q3: Oct, Nov, Dec
  /// Q4: Jan, Feb, Mar
  static Map<String, DateTime> getMtdQuarterDates(DateTime date, int quarter) {
    final startYear = getTaxYearStart(date).year;
    switch (quarter) {
      case 1:
        // Technically Q1 for HMRC often runs calendar quarters depending on stagger,
        // but for tax year alignment let's use April - June
        return {
          'start': DateTime(startYear, 4, 1),
          'end': DateTime(startYear, 6, 30, 23, 59, 59),
        };
      case 2:
        return {
          'start': DateTime(startYear, 7, 1),
          'end': DateTime(startYear, 9, 30, 23, 59, 59),
        };
      case 3:
        return {
          'start': DateTime(startYear, 10, 1),
          'end': DateTime(startYear, 12, 31, 23, 59, 59),
        };
      case 4:
        return {
          'start': DateTime(startYear + 1, 1, 1),
          'end': DateTime(startYear + 1, 3, 31, 23, 59, 59),
        };
      default:
        throw ArgumentError('Quarter must be between 1 and 4');
    }
  }
}
