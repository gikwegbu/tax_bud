import 'package:equatable/equatable.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';

abstract class ExpenseState extends Equatable {
  const ExpenseState();

  @override
  List<Object?> get props => [];
}

class ExpenseInitial extends ExpenseState {}

class ExpenseLoading extends ExpenseState {}

class ExpenseLoaded extends ExpenseState {
  final List<ExpenseModel> expenses;
  final List<ExpenseModel> filteredExpenses;
  final double totalFilteredAmount;

  const ExpenseLoaded({
    required this.expenses,
    required this.filteredExpenses,
    required this.totalFilteredAmount,
  });

  @override
  List<Object?> get props => [expenses, filteredExpenses, totalFilteredAmount];
}

class ExpenseError extends ExpenseState {
  final String message;

  const ExpenseError(this.message);

  @override
  List<Object?> get props => [message];
}
