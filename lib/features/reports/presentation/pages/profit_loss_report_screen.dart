import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fl_chart/fl_chart.dart';
import 'package:intl/intl.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/core/utils/currency_formatter.dart';
import 'package:taxbud/features/reports/presentation/bloc/reports_bloc.dart';

class ProfitLossReportScreen extends StatefulWidget {
  const ProfitLossReportScreen({super.key});

  @override
  State<ProfitLossReportScreen> createState() => _ProfitLossReportScreenState();
}

class _ProfitLossReportScreenState extends State<ProfitLossReportScreen> {
  DateTime _startDate = DateTime(DateTime.now().year, 1, 1);
  DateTime _endDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    _generateReport();
  }

  void _generateReport() {
    context.read<ReportsBloc>().add(
      GenerateReport(
        startDate: _startDate,
        endDate: _endDate,
        reportType: 'P&L',
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(
        title: const Text('Profit & Loss'),
        actions: [
          IconButton(
            icon: const Icon(Icons.picture_as_pdf),
            onPressed: () {
              context.read<ReportsBloc>().add(const ExportPDF('P&L'));
            },
          ),
        ],
      ),
      body: Column(
        children: [
          _buildDateRangeSelector(),
          Expanded(
            child: BlocBuilder<ReportsBloc, ReportsState>(
              builder: (context, state) {
                if (state is ReportsLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is ReportsLoaded &&
                    state.reportType == 'P&L') {
                  final grossIncome = state.aggregatedData['Gross Income'] ?? 0;
                  final totalExpenses =
                      state.aggregatedData['Total Expenses'] ?? 0;
                  final netProfit = state.aggregatedData['Net Profit'] ?? 0;

                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildSummaryCard(
                        'Gross Income',
                        grossIncome,
                        AppTheme.incomeGreen,
                      ),
                      const SizedBox(height: 12),
                      _buildSummaryCard(
                        'Total Expenses',
                        totalExpenses,
                        AppTheme.expenseRed,
                      ),
                      const SizedBox(height: 12),
                      const Divider(),
                      const SizedBox(height: 12),
                      _buildSummaryCard(
                        'Net Profit',
                        netProfit,
                        netProfit >= 0 ? AppTheme.primary : AppTheme.expenseRed,
                        isHero: true,
                      ),

                      const SizedBox(height: 32),
                      const Text(
                        'Income vs Expense',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 16),
                      _buildChart(grossIncome, totalExpenses),
                    ],
                  );
                } else if (state is ReportsError) {
                  return Center(child: Text('Error: ${state.message}'));
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDateRangeSelector() {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.all(16),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          _buildDateButton('From', _startDate, (date) {
            setState(() => _startDate = date);
            _generateReport();
          }),
          const Icon(Icons.arrow_forward, color: AppTheme.textSecondary),
          _buildDateButton('To', _endDate, (date) {
            setState(() => _endDate = date);
            _generateReport();
          }),
        ],
      ),
    );
  }

  Widget _buildDateButton(
    String label,
    DateTime date,
    Function(DateTime) onUpdate,
  ) {
    return InkWell(
      onTap: () async {
        final d = await showDatePicker(
          context: context,
          initialDate: date,
          firstDate: DateTime(2000),
          lastDate: DateTime.now(),
        );
        if (d != null) onUpdate(d);
      },
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: AppTheme.background,
        ),
        child: Column(
          children: [
            Text(
              label,
              style: const TextStyle(
                fontSize: 12,
                color: AppTheme.textSecondary,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              DateFormat('dd MMM yyyy').format(date),
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSummaryCard(
    String title,
    double amount,
    Color color, {
    bool isHero = false,
  }) {
    return Container(
      padding: EdgeInsets.all(isHero ? 24 : 16),
      decoration: BoxDecoration(
        color: isHero ? color.withOpacity(0.1) : AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: isHero ? color : AppTheme.cardBorder),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            title,
            style: TextStyle(
              fontSize: isHero ? 20 : 16,
              fontWeight: isHero ? FontWeight.bold : FontWeight.w500,
              color: isHero ? color : AppTheme.textPrimary,
            ),
          ),
          Text(
            CurrencyFormatter.formatWithDecimals(amount),
            style: TextStyle(
              fontSize: isHero ? 28 : 18,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildChart(double income, double expense) {
    return AspectRatio(
      aspectRatio: 1.5,
      child: BarChart(
        BarChartData(
          alignment: BarChartAlignment.spaceAround,
          maxY: (income > expense ? income : expense) * 1.2,
          barTouchData: BarTouchData(enabled: false),
          titlesData: FlTitlesData(
            show: true,
            bottomTitles: AxisTitles(
              sideTitles: SideTitles(
                showTitles: true,
                getTitlesWidget: (val, _) {
                  if (val == 0) return const Text('Income');
                  if (val == 1) return const Text('Expense');
                  return const Text('');
                },
              ),
            ),
            leftTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
            rightTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
          ),
          borderData: FlBorderData(show: false),
          barGroups: [
            BarChartGroupData(
              x: 0,
              barRods: [
                BarChartRodData(
                  toY: income,
                  color: AppTheme.incomeGreen,
                  width: 40,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
            BarChartGroupData(
              x: 1,
              barRods: [
                BarChartRodData(
                  toY: expense,
                  color: AppTheme.expenseRed,
                  width: 40,
                  borderRadius: BorderRadius.circular(4),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
