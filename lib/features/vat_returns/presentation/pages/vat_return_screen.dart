import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/core/utils/currency_formatter.dart';
import 'package:taxbud/core/utils/hmrc_tax_year.dart';
import 'package:taxbud/features/vat_returns/presentation/bloc/vat_return_bloc.dart';
import 'package:taxbud/features/vat_returns/presentation/bloc/vat_return_event.dart';
import 'package:taxbud/features/vat_returns/presentation/bloc/vat_return_state.dart';

class VATReturnScreen extends StatefulWidget {
  const VATReturnScreen({super.key});

  @override
  State<VATReturnScreen> createState() => _VATReturnScreenState();
}

class _VATReturnScreenState extends State<VATReturnScreen> {
  int _selectedQuarter = 1;
  late String _currentTaxYear;

  @override
  void initState() {
    super.initState();
    _currentTaxYear = HmrcTaxYear.getTaxYearString(DateTime.now());
    _loadReturn();
  }

  void _loadReturn() {
    context.read<VATReturnBloc>().add(
      LoadPeriod(quarter: _selectedQuarter, taxYear: _currentTaxYear),
    );
  }

  void _calculateReturn() {
    final dates = HmrcTaxYear.getMtdQuarterDates(
      DateTime.now(),
      _selectedQuarter,
    );
    context.read<VATReturnBloc>().add(
      CalculateReturn(
        quarter: _selectedQuarter,
        taxYear: _currentTaxYear,
        startDate: dates['start']!,
        endDate: dates['end']!,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('VAT Return (MTD)')),
      body: Column(
        children: [
          _buildPeriodSelector(),
          Expanded(
            child: BlocBuilder<VATReturnBloc, VATReturnState>(
              builder: (context, state) {
                if (state is VATReturnLoading) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state is VATReturnInitial) {
                  return Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(
                          Icons.calculate,
                          size: 64,
                          color: AppTheme.textSecondary,
                        ),
                        const SizedBox(height: 16),
                        const Text('No calculated return for this period.'),
                        const SizedBox(height: 16),
                        ElevatedButton(
                          onPressed: _calculateReturn,
                          child: const Text('Calculate Now'),
                        ),
                      ],
                    ),
                  );
                } else if (state is VATReturnLoaded) {
                  return ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      _buildStatusCard(state.activeReturn.status),
                      const SizedBox(height: 24),
                      const Text(
                        'MTD Box Breakdown',
                        style: TextStyle(fontSize: 18, fontWeight: bold),
                      ),
                      const SizedBox(height: 16),
                      _buildMtdBox(
                        'Box 1',
                        'VAT due on sales/outputs',
                        state.activeReturn.box1,
                      ),
                      _buildMtdBox(
                        'Box 2',
                        'VAT due on EU acquisitions',
                        state.activeReturn.box2,
                      ),
                      _buildMtdBox(
                        'Box 3',
                        'Total VAT due (Box 1 + 2)',
                        state.activeReturn.box3,
                        highlight: true,
                      ),
                      _buildMtdBox(
                        'Box 4',
                        'VAT reclaimed on purchases',
                        state.activeReturn.box4,
                      ),
                      _buildMtdBox(
                        'Box 5',
                        'Net VAT to pay/reclaim (Box 3 - 4)',
                        state.activeReturn.box5,
                        highlight: true,
                        isOwed:
                            state.activeReturn.box3 > state.activeReturn.box4,
                      ),
                      _buildMtdBox(
                        'Box 6',
                        'Total sales excl. VAT',
                        state.activeReturn.box6,
                      ),
                      _buildMtdBox(
                        'Box 7',
                        'Total purchases excl. VAT',
                        state.activeReturn.box7,
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton.icon(
                        icon: const Icon(Icons.cloud_upload),
                        label: const Text('Submit to HMRC'),
                        onPressed: () {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text(
                                'HMRC MTD API Integration required',
                              ),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 56),
                        ),
                      ),
                      const SizedBox(height: 16),
                      TextButton.icon(
                        icon: const Icon(Icons.picture_as_pdf),
                        label: const Text('Export PDF Report'),
                        onPressed: () {
                          context.read<VATReturnBloc>().add(
                            ExportReturn(state.activeReturn),
                          );
                        },
                      ),
                    ],
                  );
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPeriodSelector() {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Tax Year: $_currentTaxYear',
            style: const TextStyle(fontWeight: FontWeight.bold),
          ),
          DropdownButton<int>(
            value: _selectedQuarter,
            underline: const SizedBox(),
            items: [1, 2, 3, 4]
                .map(
                  (q) => DropdownMenuItem(value: q, child: Text('Quarter $q')),
                )
                .toList(),
            onChanged: (val) {
              if (val != null) {
                setState(() => _selectedQuarter = val);
                _loadReturn();
              }
            },
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard(String status) {
    final isDraft = status == 'Draft';
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDraft
            ? AppTheme.accent.withOpacity(0.1)
            : AppTheme.incomeGreen.withOpacity(0.1),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
          color: isDraft ? AppTheme.accent : AppTheme.incomeGreen,
        ),
      ),
      child: Row(
        children: [
          Icon(
            isDraft ? Icons.edit_note : Icons.check_circle,
            color: isDraft ? AppTheme.accent : AppTheme.incomeGreen,
            size: 32,
          ),
          const SizedBox(width: 16),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                status,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                  color: isDraft ? AppTheme.accent : AppTheme.incomeGreen,
                ),
              ),
              if (!isDraft) const Text('Successfully submitted to HMRC'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMtdBox(
    String boxName,
    String description,
    double amount, {
    bool highlight = false,
    bool? isOwed,
  }) {
    Color amountColor = AppTheme.textPrimary;
    if (highlight) {
      if (isOwed == true) {
        amountColor = AppTheme.expenseRed;
      } else if (isOwed == false) {
        amountColor = AppTheme.incomeGreen;
      } else {
        amountColor = AppTheme.vatPurple;
      }
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: highlight ? AppTheme.surface : AppTheme.background,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(
          color: highlight
              ? AppTheme.vatPurple.withOpacity(0.5)
              : AppTheme.cardBorder,
        ),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: AppTheme.cardBorder,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Text(
              boxName,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              description,
              style: const TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 12,
              ),
            ),
          ),
          Text(
            CurrencyFormatter.formatWithDecimals(amount),
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: amountColor,
            ),
          ),
        ],
      ),
    );
  }
}

const bold = FontWeight.bold;
