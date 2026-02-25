import 'package:go_router/go_router.dart';

// Import screens (We will create these next)
import 'package:taxbud/features/settings/presentation/pages/splash_screen.dart';
import 'package:taxbud/features/settings/presentation/pages/onboarding_screen.dart';
import 'package:taxbud/features/settings/presentation/pages/business_setup_screen.dart';
import 'package:taxbud/features/dashboard/presentation/pages/dashboard_screen.dart';
import 'package:taxbud/features/expenses/presentation/pages/add_expense_screen.dart';
import 'package:taxbud/features/receipt_scanner/presentation/pages/receipt_scanner_screen.dart';
import 'package:taxbud/features/income/presentation/pages/income_screen.dart';
import 'package:taxbud/features/vat_returns/presentation/pages/vat_return_screen.dart';
import 'package:taxbud/features/reports/presentation/pages/profit_loss_report_screen.dart';
import 'package:taxbud/features/reports/presentation/pages/mileage_tracker_screen.dart';
import 'package:taxbud/features/categories/presentation/pages/categories_screen.dart';
import 'package:taxbud/features/settings/presentation/pages/settings_screen.dart';

class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: '/splash',
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/setup',
        builder: (context, state) => const BusinessSetupScreen(),
      ),
      GoRoute(
        path: '/dashboard',
        builder: (context, state) => const DashboardScreen(),
      ),
      GoRoute(
        path: '/add-expense',
        builder: (context, state) => const AddExpenseScreen(),
      ),
      GoRoute(
        path: '/scan-receipt',
        builder: (context, state) => const ReceiptScannerScreen(),
      ),
      GoRoute(
        path: '/add-income',
        builder: (context, state) => const IncomeScreen(),
      ),
      GoRoute(
        path: '/vat-returns',
        builder: (context, state) => const VATReturnScreen(),
      ),
      GoRoute(
        path: '/reports',
        builder: (context, state) => const ProfitLossReportScreen(),
      ),
      GoRoute(
        path: '/mileage',
        builder: (context, state) => const MileageTrackerScreen(),
      ),
      GoRoute(
        path: '/categories',
        builder: (context, state) => const CategoriesScreen(),
      ),
      GoRoute(
        path: '/settings',
        builder: (context, state) => const SettingsScreen(),
      ),
    ],
  );
}
