import 'package:equatable/equatable.dart';
import 'package:taxbud/features/income/data/models/income_model.dart';

abstract class IncomeEvent extends Equatable {
  const IncomeEvent();

  @override
  List<Object?> get props => [];
}

class LoadIncome extends IncomeEvent {}

class AddIncome extends IncomeEvent {
  final IncomeModel income;

  const AddIncome(this.income);

  @override
  List<Object?> get props => [income];
}

class EditIncome extends IncomeEvent {
  final IncomeModel income;

  const EditIncome(this.income);

  @override
  List<Object?> get props => [income];
}

class DeleteIncome extends IncomeEvent {
  final int id;

  const DeleteIncome(this.id);

  @override
  List<Object?> get props => [id];
}
