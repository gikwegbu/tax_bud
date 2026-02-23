// GENERATED CODE - DO NOT MODIFY BY HAND

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:get_it/get_it.dart' as _i1;
import 'package:injectable/injectable.dart' as _i2;
import 'package:isar/isar.dart' as _i4;

import 'features/dashboard/presentation/bloc/dashboard_cubit.dart' as _i3;
import 'features/expenses/presentation/bloc/expense_bloc.dart' as _i5;
import 'features/income/presentation/bloc/income_bloc.dart' as _i6;
import 'features/receipt_scanner/presentation/bloc/receipt_scanner_bloc.dart'
    as _i8;
import 'features/reports/presentation/bloc/mileage_cubit.dart' as _i7;
import 'features/reports/presentation/bloc/reports_bloc.dart' as _i9;
import 'features/vat_returns/presentation/bloc/vat_return_bloc.dart' as _i10;

extension GetItInjectableX on _i1.GetIt {
// initializes the registration of main-scope dependencies inside of GetIt
  _i1.GetIt init({
    String? environment,
    _i2.EnvironmentFilter? environmentFilter,
  }) {
    final gh = _i2.GetItHelper(
      this,
      environment,
      environmentFilter,
    );
    gh.factory<_i3.DashboardCubit>(() => _i3.DashboardCubit(gh<_i4.Isar>()));
    gh.factory<_i5.ExpenseBloc>(() => _i5.ExpenseBloc(gh<_i4.Isar>()));
    gh.factory<_i6.IncomeBloc>(() => _i6.IncomeBloc(gh<_i4.Isar>()));
    gh.factory<_i7.MileageCubit>(() => _i7.MileageCubit(gh<_i4.Isar>()));
    gh.factory<_i8.ReceiptScannerBloc>(() => _i8.ReceiptScannerBloc());
    gh.factory<_i9.ReportsBloc>(() => _i9.ReportsBloc(gh<_i4.Isar>()));
    gh.factory<_i10.VATReturnBloc>(() => _i10.VATReturnBloc(gh<_i4.Isar>()));
    return this;
  }
}
