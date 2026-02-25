import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:injectable/injectable.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'package:taxbud/features/vat_returns/presentation/bloc/vat_return_event.dart';
import 'package:taxbud/features/vat_returns/presentation/bloc/vat_return_state.dart';
import 'package:taxbud/features/vat_returns/data/models/vat_return_model.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';
import 'package:taxbud/features/income/data/models/income_model.dart';

@injectable
class VATReturnBloc extends Bloc<VATReturnEvent, VATReturnState> {
  final Isar isar;

  VATReturnBloc(this.isar) : super(VATReturnInitial()) {
    on<LoadPeriod>(_onLoadPeriod);
    on<CalculateReturn>(_onCalculateReturn);
    on<ExportReturn>(_onExportReturn);
  }

  Future<void> _onLoadPeriod(
    LoadPeriod event,
    Emitter<VATReturnState> emit,
  ) async {
    emit(VATReturnLoading());
    try {
      final existingReturn = await isar.vATReturnModels
          .where()
          .filter()
          .periodEqualTo(event.quarter)
          .and()
          .taxYearEqualTo(event.taxYear)
          .findFirst();

      final history = await isar.vATReturnModels.where().findAll();

      if (existingReturn != null) {
        emit(VATReturnLoaded(activeReturn: existingReturn, history: history));
      } else {
        // We will trigger a calculation if not found
        emit(VATReturnInitial());
      }
    } catch (e) {
      emit(VATReturnError(e.toString()));
    }
  }

  Future<void> _onCalculateReturn(
    CalculateReturn event,
    Emitter<VATReturnState> emit,
  ) async {
    emit(VATReturnLoading());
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

      double box1 = 0;
      double box6 = 0;
      for (var inc in incomeQuery) {
        box1 += inc.vatCollected;
        box6 += inc.amount - inc.vatCollected;
      }

      double box4 = 0;
      double box7 = 0;
      for (var exp in expenseQuery) {
        if (exp.isBusiness) {
          box4 += exp.vatAmount;
          box7 += (exp.amount - exp.vatAmount);
        }
      }

      final box3 = box1 + 0; // Assuming Box 2 is 0 for simplicity
      final box5 = (box3 - box4).abs();

      // If Box 3 > Box 4, VAT to pay. If Box 4 > Box 3, VAT Reclaim.

      final newModel = VATReturnModel()
        ..period = event.quarter
        ..taxYear = event.taxYear
        ..box1 = box1
        ..box2 = 0
        ..box3 = box3
        ..box4 = box4
        ..box5 = box5
        ..box6 = box6
        ..box7 = box7
        ..box8 = 0
        ..box9 = 0
        ..status = 'Draft';

      await isar.writeTxn(() async {
        await isar.vATReturnModels.put(newModel);
      });

      final history = await isar.vATReturnModels.where().findAll();

      emit(VATReturnLoaded(activeReturn: newModel, history: history));
    } catch (e) {
      emit(VATReturnError(e.toString()));
    }
  }

  Future<void> _onExportReturn(
    ExportReturn event,
    Emitter<VATReturnState> emit,
  ) async {
    try {
      // Create a mock PDF logic for now (later integrated with 'pdf' package)
      final dir = await getApplicationDocumentsDirectory();
      final String path =
          '${dir.path}/vat_return_${event.returnModel.taxYear.replaceAll('/', '_')}_Q${event.returnModel.period}.pdf';

      // Update DB with path
      event.returnModel.pdfPath = path;
      await isar.writeTxn(() async {
        await isar.vATReturnModels.put(event.returnModel);
      });

      // Scaffold for actual PDF Generation

      emit(VATReturnExported(path));
    } catch (e) {
      emit(VATReturnError(e.toString()));
    }
  }
}
