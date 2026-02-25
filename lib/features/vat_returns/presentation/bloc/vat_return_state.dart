import 'package:equatable/equatable.dart';
import 'package:taxbud/features/vat_returns/data/models/vat_return_model.dart';

abstract class VATReturnState extends Equatable {
  const VATReturnState();

  @override
  List<Object?> get props => [];
}

class VATReturnInitial extends VATReturnState {}

class VATReturnLoading extends VATReturnState {}

class VATReturnLoaded extends VATReturnState {
  final VATReturnModel activeReturn;
  final List<VATReturnModel> history;

  const VATReturnLoaded({required this.activeReturn, required this.history});

  @override
  List<Object?> get props => [activeReturn, history];
}

class VATReturnExported extends VATReturnState {
  final String pdfPath;

  const VATReturnExported(this.pdfPath);

  @override
  List<Object?> get props => [pdfPath];
}

class VATReturnError extends VATReturnState {
  final String message;

  const VATReturnError(this.message);

  @override
  List<Object?> get props => [message];
}
