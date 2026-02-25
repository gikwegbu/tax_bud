import 'package:equatable/equatable.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';

abstract class ExpenseEvent extends Equatable {
  const ExpenseEvent();

  @override
  List<Object?> get props => [];
}

class LoadExpenses extends ExpenseEvent {}

class AddExpense extends ExpenseEvent {
  final ExpenseModel expense;

  const AddExpense(this.expense);

  @override
  List<Object?> get props => [expense];
}

class EditExpense extends ExpenseEvent {
  final ExpenseModel expense;

  const EditExpense(this.expense);

  @override
  List<Object?> get props => [expense];
}

class DeleteExpense extends ExpenseEvent {
  final int id;

  const DeleteExpense(this.id);

  @override
  List<Object?> get props => [id];
}

class FilterExpenses extends ExpenseEvent {
  final int? categoryId;
  final String? vatStatus;
  final DateTime? startDate;
  final DateTime? endDate;
  final double? minAmount;
  final double? maxAmount;

  const FilterExpenses({
    this.categoryId,
    this.vatStatus,
    this.startDate,
    this.endDate,
    this.minAmount,
    this.maxAmount,
  });

  @override
  List<Object?> get props => [
    categoryId,
    vatStatus,
    startDate,
    endDate,
    minAmount,
    maxAmount,
  ];
}
