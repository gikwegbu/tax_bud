part of 'dashboard_cubit.dart';

abstract class DashboardState extends Equatable {
  const DashboardState();

  @override
  List<Object?> get props => [];
}

class DashboardInitial extends DashboardState {}

class DashboardLoading extends DashboardState {}

class DashboardLoaded extends DashboardState {
  final double totalIncome;
  final double totalExpenses;
  final double netProfit;
  final double vatCollected;
  final double vatReclaimable;
  final int daysRemainingInTaxYear;
  final double taxYearProgress;
  final bool isApproachingThreshold;

  const DashboardLoaded({
    required this.totalIncome,
    required this.totalExpenses,
    required this.netProfit,
    required this.vatCollected,
    required this.vatReclaimable,
    required this.daysRemainingInTaxYear,
    required this.taxYearProgress,
    required this.isApproachingThreshold,
  });

  @override
  List<Object?> get props => [
    totalIncome,
    totalExpenses,
    netProfit,
    vatCollected,
    vatReclaimable,
    daysRemainingInTaxYear,
    taxYearProgress,
    isApproachingThreshold,
  ];
}

class DashboardError extends DashboardState {
  final String message;

  const DashboardError(this.message);

  @override
  List<Object?> get props => [message];
}
