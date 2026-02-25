import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/core/utils/currency_formatter.dart';
import 'package:taxbud/features/reports/presentation/bloc/mileage_cubit.dart';

class MileageTrackerScreen extends StatefulWidget {
  const MileageTrackerScreen({super.key});

  @override
  State<MileageTrackerScreen> createState() => _MileageTrackerScreenState();
}

class _MileageTrackerScreenState extends State<MileageTrackerScreen> {
  final _formKey = GlobalKey<FormState>();

  final _fromController = TextEditingController();
  final _toController = TextEditingController();
  final _milesController = TextEditingController();
  final _purposeController = TextEditingController();
  DateTime _selectedDate = DateTime.now();

  @override
  void initState() {
    super.initState();
    context.read<MileageCubit>().loadLogs();
  }

  void _logJourney() {
    if (_formKey.currentState!.validate()) {
      context.read<MileageCubit>().logJourney(
        fromLocation: _fromController.text,
        toLocation: _toController.text,
        miles: double.parse(_milesController.text),
        purpose: _purposeController.text,
        date: _selectedDate,
      );

      _fromController.clear();
      _toController.clear();
      _milesController.clear();
      _purposeController.clear();

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Mileage logged successfully!')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Mileage Tracker')),
      body: BlocBuilder<MileageCubit, MileageState>(
        builder: (context, state) {
          if (state is MileageLoading) {
            return const Center(child: CircularProgressIndicator());
          } else if (state is MileageLoaded) {
            return ListView(
              padding: const EdgeInsets.all(16),
              children: [
                _buildSummaryHero(
                  state.totalMiles,
                  state.totalCalculatedAmount,
                ),
                const SizedBox(height: 24),
                const Text(
                  'Log New Journey',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                _buildLogForm(),
                const SizedBox(height: 32),
                const Text(
                  'Recent Journeys',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                if (state.logs.isEmpty)
                  const Center(child: Text('No mileage logged yet.'))
                else
                  ...state.logs.reversed
                      .take(10)
                      .map((log) => _buildLogCard(log))
                      ,
              ],
            );
          }
          return const SizedBox.shrink();
        },
      ),
    );
  }

  Widget _buildSummaryHero(double miles, double amount) {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppTheme.primary,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              Column(
                children: [
                  const Text(
                    'Total Miles (YTD)',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    '${miles.toStringAsFixed(1)} mi',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
              Container(width: 1, height: 40, color: Colors.white30),
              Column(
                children: [
                  const Text(
                    'Claimable Amount',
                    style: TextStyle(color: Colors.white70),
                  ),
                  Text(
                    CurrencyFormatter.formatWithDecimals(amount),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 16),
          const Text(
            'HMRC Approved Rate: 45p for first 10k miles, 25p thereafter.',
            style: TextStyle(color: Colors.white54, fontSize: 12),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildLogForm() {
    return Form(
      key: _formKey,
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: AppTheme.surface,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppTheme.cardBorder),
        ),
        child: Column(
          children: [
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _fromController,
                    decoration: const InputDecoration(
                      labelText: 'From',
                      prefixIcon: Icon(Icons.location_on_outlined),
                    ),
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextFormField(
                    controller: _toController,
                    decoration: const InputDecoration(
                      labelText: 'To',
                      prefixIcon: Icon(Icons.flag_outlined),
                    ),
                    validator: (v) => v!.isEmpty ? 'Required' : null,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextFormField(
                    controller: _milesController,
                    decoration: const InputDecoration(
                      labelText: 'Miles',
                      prefixIcon: Icon(Icons.directions_car),
                    ),
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    validator: (v) =>
                        double.tryParse(v ?? '') == null ? 'Invalid' : null,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: InkWell(
                    onTap: () async {
                      final d = await showDatePicker(
                        context: context,
                        initialDate: _selectedDate,
                        firstDate: DateTime(2000),
                        lastDate: DateTime.now(),
                      );
                      if (d != null) setState(() => _selectedDate = d);
                    },
                    child: InputDecorator(
                      decoration: const InputDecoration(
                        labelText: 'Date',
                        prefixIcon: Icon(Icons.calendar_today),
                      ),
                      child: Text(
                        DateFormat('dd MMM yyyy').format(_selectedDate),
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _purposeController,
              decoration: const InputDecoration(
                labelText: 'Business Purpose (e.g. Client meeting)',
              ),
              validator: (v) => v!.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _logJourney,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text('Log Journey'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildLogCard(log) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.cardBorder),
      ),
      child: Row(
        children: [
          CircleAvatar(
            backgroundColor: AppTheme.primary.withOpacity(0.1),
            child: const Icon(Icons.directions_car, color: AppTheme.primary),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '${log.fromLocation} to ${log.toLocation}',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Text(
                  log.purpose,
                  style: const TextStyle(
                    color: AppTheme.textSecondary,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                '${log.miles} mi',
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              Text(
                CurrencyFormatter.formatWithDecimals(log.calculatedAmount),
                style: const TextStyle(
                  color: AppTheme.incomeGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
