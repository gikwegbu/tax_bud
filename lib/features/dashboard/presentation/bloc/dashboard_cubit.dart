import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';
import 'package:taxbud/core/utils/hmrc_tax_year.dart';

part 'dashboard_state.dart';

@injectable
class DashboardCubit extends Cubit<DashboardState> {
  final Isar isar;

  DashboardCubit(this.isar) : super(DashboardInitial());

  Future<void> loadDashboardData() async {
    emit(DashboardLoading());
    try {
      final now = DateTime.now();
      final daysRemaining = HmrcTaxYear.getDaysRemainingInTaxYear(now);
      final taxYearProgress = HmrcTaxYear.getTaxYearProgress(now);

      // We will perform complex aggregations in a repository,
      // but for scaffolding we provide empty values.
      // This will be replaced by Isar query logic.

      emit(
        DashboardLoaded(
          totalIncome: 0.0,
          totalExpenses: 0.0,
          netProfit: 0.0,
          vatCollected: 0.0,
          vatReclaimable: 0.0,
          daysRemainingInTaxYear: daysRemaining,
          taxYearProgress: taxYearProgress,
          isApproachingThreshold: false,
        ),
      );
    } catch (e) {
      emit(DashboardError(e.toString()));
    }
  }
}
