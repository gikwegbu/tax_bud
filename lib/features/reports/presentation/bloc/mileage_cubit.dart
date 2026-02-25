import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';

import 'package:taxbud/features/reports/data/models/mileage_log_model.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';

abstract class MileageState extends Equatable {
  const MileageState();

  @override
  List<Object?> get props => [];
}

class MileageInitial extends MileageState {}

class MileageLoading extends MileageState {}

class MileageLoaded extends MileageState {
  final List<MileageLogModel> logs;
  final double totalMiles;
  final double totalCalculatedAmount;

  const MileageLoaded(this.logs, this.totalMiles, this.totalCalculatedAmount);

  @override
  List<Object?> get props => [logs, totalMiles, totalCalculatedAmount];
}

class MileageError extends MileageState {
  final String message;

  const MileageError(this.message);

  @override
  List<Object?> get props => [message];
}

@injectable
class MileageCubit extends Cubit<MileageState> {
  final Isar isar;

  MileageCubit(this.isar) : super(MileageInitial());

  Future<void> loadLogs() async {
    emit(MileageLoading());
    try {
      final logs = await isar.mileageLogModels.where().findAll();
      final totalMiles = logs.fold(0.0, (sum, log) => sum + log.miles);
      final totalAmount = logs.fold(
        0.0,
        (sum, log) => sum + log.calculatedAmount,
      );

      emit(MileageLoaded(logs, totalMiles, totalAmount));
    } catch (e) {
      emit(MileageError(e.toString()));
    }
  }

  Future<void> logJourney({
    required String fromLocation,
    required String toLocation,
    required double miles,
    required String purpose,
    required DateTime date,
  }) async {
    try {
      // 45p for first 10k miles, 25p thereafter. We need to check current total.
      final logsThisYear = await isar.mileageLogModels
          .where()
          .findAll(); // Should filter by year
      final currentTotal = logsThisYear.fold(
        0.0,
        (sum, log) => sum + log.miles,
      );

      double rateApplied = currentTotal < 10000 ? 0.45 : 0.25;
      if (currentTotal < 10000 && (currentTotal + miles) > 10000) {
        // Complex boundary split logic can be handled here, simplified for now:
        rateApplied = 0.45;
      }

      final amount = miles * rateApplied;

      final model = MileageLogModel()
        ..fromLocation = fromLocation
        ..toLocation = toLocation
        ..miles = miles
        ..purpose = purpose
        ..date = date
        ..rateApplied = rateApplied
        ..calculatedAmount = amount;

      final expense = ExpenseModel()
        ..amount = amount
        ..vatAmount = 0
        ..vatTreatment = 'outsideScope'
        ..categoryId =
            1 // Mileage category ID
        ..description = 'Mileage: $fromLocation to $toLocation ($miles miles)'
        ..date = date
        ..isBusiness = true
        ..isMileage = true;

      await isar.writeTxn(() async {
        await isar.mileageLogModels.put(model);
        await isar.expenseModels.put(expense); // Mileage auto-generates expense
      });

      await loadLogs();
    } catch (e) {
      emit(MileageError(e.toString()));
    }
  }
}
