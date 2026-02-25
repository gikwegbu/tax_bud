import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';

import 'package:taxbud/features/expenses/presentation/bloc/expense_event.dart';
import 'package:taxbud/features/expenses/presentation/bloc/expense_state.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';

@injectable
class ExpenseBloc extends Bloc<ExpenseEvent, ExpenseState> {
  final Isar isar;

  ExpenseBloc(this.isar) : super(ExpenseInitial()) {
    on<LoadExpenses>(_onLoadExpenses);
    on<AddExpense>(_onAddExpense);
    on<EditExpense>(_onEditExpense);
    on<DeleteExpense>(_onDeleteExpense);
    on<FilterExpenses>(_onFilterExpenses);
  }

  Future<void> _onLoadExpenses(
    LoadExpenses event,
    Emitter<ExpenseState> emit,
  ) async {
    emit(ExpenseLoading());
    try {
      final expenses = await isar.expenseModels.where().findAll();
      final total = expenses.fold(0.0, (sum, item) => sum + item.amount);

      emit(
        ExpenseLoaded(
          expenses: expenses,
          filteredExpenses: expenses,
          totalFilteredAmount: total,
        ),
      );
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  Future<void> _onAddExpense(
    AddExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    try {
      await isar.writeTxn(() async {
        await isar.expenseModels.put(event.expense);
      });
      add(LoadExpenses());
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  Future<void> _onEditExpense(
    EditExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    try {
      await isar.writeTxn(() async {
        await isar.expenseModels.put(event.expense);
      });
      add(LoadExpenses());
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  Future<void> _onDeleteExpense(
    DeleteExpense event,
    Emitter<ExpenseState> emit,
  ) async {
    try {
      await isar.writeTxn(() async {
        await isar.expenseModels.delete(event.id);
      });
      add(LoadExpenses());
    } catch (e) {
      emit(ExpenseError(e.toString()));
    }
  }

  Future<void> _onFilterExpenses(
    FilterExpenses event,
    Emitter<ExpenseState> emit,
  ) async {
    final currentState = state;
    if (currentState is ExpenseLoaded) {
      // Client-side filtering for complex multi-criteria
      var filtered = currentState.expenses;

      if (event.categoryId != null) {
        filtered = filtered
            .where((e) => e.categoryId == event.categoryId)
            .toList();
      }
      if (event.vatStatus != null) {
        filtered = filtered
            .where((e) => e.vatTreatment == event.vatStatus)
            .toList();
      }
      if (event.startDate != null) {
        filtered = filtered
            .where(
              (e) => e.date.isAfter(
                event.startDate!.subtract(const Duration(days: 1)),
              ),
            )
            .toList();
      }
      if (event.endDate != null) {
        filtered = filtered
            .where(
              (e) =>
                  e.date.isBefore(event.endDate!.add(const Duration(days: 1))),
            )
            .toList();
      }
      if (event.minAmount != null) {
        filtered = filtered.where((e) => e.amount >= event.minAmount!).toList();
      }
      if (event.maxAmount != null) {
        filtered = filtered.where((e) => e.amount <= event.maxAmount!).toList();
      }

      final total = filtered.fold(0.0, (sum, item) => sum + item.amount);

      emit(
        ExpenseLoaded(
          expenses: currentState.expenses, // preserve full list
          filteredExpenses: filtered,
          totalFilteredAmount: total,
        ),
      );
    }
  }
}
