import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';

import 'package:taxbud/features/expenses/data/models/expense_model.dart';
import 'package:taxbud/features/income/data/models/income_model.dart';

abstract class ReportsEvent extends Equatable {
  const ReportsEvent();

  @override
  List<Object?> get props => [];
}

class GenerateReport extends ReportsEvent {
  final DateTime startDate;
  final DateTime endDate;
  final String reportType; // 'P&L', 'CategoryBreakdown', 'TaxYearSummary'

  const GenerateReport({
    required this.startDate,
    required this.endDate,
    required this.reportType,
  });

  @override
  List<Object?> get props => [startDate, endDate, reportType];
}

class ExportPDF extends ReportsEvent {
  final String reportType;

  const ExportPDF(this.reportType);

  @override
  List<Object?> get props => [reportType];
}

abstract class ReportsState extends Equatable {
  const ReportsState();

  @override
  List<Object?> get props => [];
}

class ReportsInitial extends ReportsState {}

class ReportsLoading extends ReportsState {}

class ReportsLoaded extends ReportsState {
  final Map<String, double> aggregatedData;
  final String reportType;

  const ReportsLoaded(this.aggregatedData, this.reportType);

  @override
  List<Object?> get props => [aggregatedData, reportType];
}

class ReportsError extends ReportsState {
  final String message;
  const ReportsError(this.message);
  @override
  List<Object?> get props => [message];
}

@injectable
class ReportsBloc extends Bloc<ReportsEvent, ReportsState> {
  final Isar isar;

  ReportsBloc(this.isar) : super(ReportsInitial()) {
    on<GenerateReport>(_onGenerateReport);
    on<ExportPDF>(_onExportPDF);
  }

  Future<void> _onGenerateReport(
    GenerateReport event,
    Emitter<ReportsState> emit,
  ) async {
    emit(ReportsLoading());
    try {
      final incomeQuery = await isar.incomeModels
          .where()
          .filter()
          .dateBetween(event.startDate, event.endDate)
          .findAll();

      final expenseQuery = await isar.expenseModels
          .where()
          .filter()
          .dateBetween(event.startDate, event.endDate)
          .findAll();

      Map<String, double> data = {};

      if (event.reportType == 'P&L') {
        double totalColIncome = incomeQuery.fold(0, (sum, i) => sum + i.amount);
        double totalExp = expenseQuery.fold(0, (sum, e) => sum + e.amount);
        data['Gross Income'] = totalColIncome;
        data['Total Expenses'] = totalExp;
        data['Net Profit'] = totalColIncome - totalExp;
      }

      emit(ReportsLoaded(data, event.reportType));
    } catch (e) {
      emit(ReportsError(e.toString()));
    }
  }

  Future<void> _onExportPDF(ExportPDF event, Emitter<ReportsState> emit) async {
    // Generate PDF via printing/pdf
  }
}
