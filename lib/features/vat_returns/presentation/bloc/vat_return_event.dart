import 'package:equatable/equatable.dart';
import 'package:taxbud/features/vat_returns/data/models/vat_return_model.dart';

abstract class VATReturnEvent extends Equatable {
  const VATReturnEvent();

  @override
  List<Object?> get props => [];
}

class LoadPeriod extends VATReturnEvent {
  final int quarter;
  final String taxYear;

  const LoadPeriod({required this.quarter, required this.taxYear});

  @override
  List<Object?> get props => [quarter, taxYear];
}

class CalculateReturn extends VATReturnEvent {
  final int quarter;
  final String taxYear;
  final DateTime startDate;
  final DateTime endDate;

  const CalculateReturn({
    required this.quarter,
    required this.taxYear,
    required this.startDate,
    required this.endDate,
  });

  @override
  List<Object?> get props => [quarter, taxYear, startDate, endDate];
}

class ExportReturn extends VATReturnEvent {
  final VATReturnModel returnModel;

  const ExportReturn(this.returnModel);

  @override
  List<Object?> get props => [returnModel];
}
