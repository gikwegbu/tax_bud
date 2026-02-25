import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';

import 'package:taxbud/core/router/app_router.dart';
import 'package:taxbud/features/dashboard/presentation/bloc/dashboard_cubit.dart';
import 'package:taxbud/features/expenses/presentation/bloc/expense_bloc.dart';
import 'package:taxbud/features/income/presentation/bloc/income_bloc.dart';
import 'package:taxbud/features/reports/presentation/bloc/reports_bloc.dart';
import 'package:taxbud/features/reports/presentation/bloc/mileage_cubit.dart';
import 'package:taxbud/features/receipt_scanner/presentation/bloc/receipt_scanner_bloc.dart';
import 'package:taxbud/features/vat_returns/presentation/bloc/vat_return_bloc.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/injection_container.dart';

import 'package:taxbud/features/settings/data/models/business_profile_model.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';
import 'package:taxbud/features/income/data/models/income_model.dart';
import 'package:taxbud/features/categories/data/models/category_model.dart';
import 'package:taxbud/features/expenses/data/models/supplier_model.dart';
import 'package:taxbud/features/reports/data/models/mileage_log_model.dart';
import 'package:taxbud/features/vat_returns/data/models/vat_return_model.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Isar
  final dir = await getApplicationDocumentsDirectory();
  final isar = await Isar.open([
    BusinessProfileModelSchema,
    ExpenseModelSchema,
    IncomeModelSchema,
    CategoryModelSchema,
    SupplierModelSchema,
    MileageLogModelSchema,
    VATReturnModelSchema,
  ], directory: dir.path);

  // Register Isar instance in GetIt
  sl.registerSingleton<Isar>(isar);

  // Initialize Dependency Injection
  configureDependencies();

  runApp(const TaxBudApp());
}

class TaxBudApp extends StatelessWidget {
  const TaxBudApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<DashboardCubit>(create: (_) => sl<DashboardCubit>()),
        BlocProvider<ExpenseBloc>(create: (_) => sl<ExpenseBloc>()),
        BlocProvider<IncomeBloc>(create: (_) => sl<IncomeBloc>()),
        BlocProvider<ReportsBloc>(create: (_) => sl<ReportsBloc>()),
        BlocProvider<MileageCubit>(create: (_) => sl<MileageCubit>()),
        BlocProvider<ReceiptScannerBloc>(
          create: (_) => sl<ReceiptScannerBloc>(),
        ),
        BlocProvider<VATReturnBloc>(create: (_) => sl<VATReturnBloc>()),
      ],
      child: MaterialApp.router(
        title: 'TaxBud',
        theme: AppTheme.lightTheme,
        routerConfig: AppRouter.router,
        debugShowCheckedModeBanner: false,
      ),
    );
  }
}
