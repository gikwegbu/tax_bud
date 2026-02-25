import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';

import 'package:taxbud/features/income/presentation/bloc/income_event.dart';
import 'package:taxbud/features/income/presentation/bloc/income_state.dart';
import 'package:taxbud/features/income/data/models/income_model.dart';

@injectable
class IncomeBloc extends Bloc<IncomeEvent, IncomeState> {
  final Isar isar;

  IncomeBloc(this.isar) : super(IncomeInitial()) {
    on<LoadIncome>(_onLoadIncome);
    on<AddIncome>(_onAddIncome);
    on<EditIncome>(_onEditIncome);
    on<DeleteIncome>(_onDeleteIncome);
  }

  Future<void> _onLoadIncome(
    LoadIncome event,
    Emitter<IncomeState> emit,
  ) async {
    emit(IncomeLoading());
    try {
      final incomes = await isar.incomeModels.where().findAll();
      final total = incomes.fold(0.0, (sum, item) => sum + item.amount);

      emit(IncomeLoaded(incomes: incomes, totalAmount: total));
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }

  Future<void> _onAddIncome(AddIncome event, Emitter<IncomeState> emit) async {
    try {
      await isar.writeTxn(() async {
        await isar.incomeModels.put(event.income);
      });
      add(LoadIncome());
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }

  Future<void> _onEditIncome(
    EditIncome event,
    Emitter<IncomeState> emit,
  ) async {
    try {
      await isar.writeTxn(() async {
        await isar.incomeModels.put(event.income);
      });
      add(LoadIncome());
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }

  Future<void> _onDeleteIncome(
    DeleteIncome event,
    Emitter<IncomeState> emit,
  ) async {
    try {
      await isar.writeTxn(() async {
        await isar.incomeModels.delete(event.id);
      });
      add(LoadIncome());
    } catch (e) {
      emit(IncomeError(e.toString()));
    }
  }
}
