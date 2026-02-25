import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/features/expenses/data/models/expense_model.dart';
import 'package:taxbud/features/expenses/presentation/bloc/expense_bloc.dart';
import 'package:taxbud/features/expenses/presentation/bloc/expense_event.dart';
import 'package:taxbud/core/utils/vat_calculator.dart';
import 'package:taxbud/core/constants/tax_constants.dart';

class AddExpenseScreen extends StatefulWidget {
  final ExpenseModel? preFilledExpense;

  const AddExpenseScreen({super.key, this.preFilledExpense});

  @override
  State<AddExpenseScreen> createState() => _AddExpenseScreenState();
}

class _AddExpenseScreenState extends State<AddExpenseScreen> {
  final _formKey = GlobalKey<FormState>();

  late TextEditingController _amountController;
  late TextEditingController _supplierController;
  late TextEditingController _descriptionController;

  VatTreatment _vatTreatment = VatTreatment.inclusive;
  double _calculatedVat = 0.0;
  DateTime _selectedDate = DateTime.now();
  String _selectedCategory = TaxConstants.hmrcExpenseCategories.first['name']!;
  bool _isBusiness = true;

  @override
  void initState() {
    super.initState();
    _amountController = TextEditingController(
      text: widget.preFilledExpense?.amount.toString() ?? '',
    );
    _supplierController = TextEditingController(
      text: widget.preFilledExpense?.description.split('from ').last ?? '',
    );
    _descriptionController = TextEditingController(
      text: widget.preFilledExpense?.description ?? '',
    );
    if (widget.preFilledExpense != null) {
      _selectedDate = widget.preFilledExpense!.date;
      _calculatedVat = widget.preFilledExpense!.vatAmount;
    }

    _amountController.addListener(_recalculateVat);
  }

  void _recalculateVat() {
    if (_amountController.text.isEmpty) {
      setState(() => _calculatedVat = 0.0);
      return;
    }
    final amount = double.tryParse(_amountController.text);
    if (amount != null) {
      final res = VatCalculator.calculateVat(amount, _vatTreatment);
      setState(() {
        _calculatedVat = res['vat'] ?? 0.0;
      });
    }
  }

  @override
  void dispose() {
    _amountController.dispose();
    _supplierController.dispose();
    _descriptionController.dispose();
    super.dispose();
  }

  void _saveExpense() {
    if (_formKey.currentState!.validate()) {
      final amount = double.parse(_amountController.text);
      final expense = ExpenseModel()
        ..amount = amount
        ..vatAmount = _calculatedVat
        ..vatTreatment = _vatTreatment.name
        ..categoryId = TaxConstants.hmrcExpenseCategories.indexWhere(
          (c) => c['name'] == _selectedCategory,
        )
        ..description = _descriptionController.text.isNotEmpty
            ? _descriptionController.text
            : 'Expense from ${_supplierController.text}'
        ..date = _selectedDate
        ..isBusiness = _isBusiness
        ..isMileage = false;

      context.read<ExpenseBloc>().add(AddExpense(expense));
      context.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Add Expense')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            TextFormField(
              controller: _amountController,
              decoration: const InputDecoration(
                labelText: 'Amount (£)',
                prefixIcon: Icon(Icons.currency_pound),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
              validator: (val) => val == null || double.tryParse(val) == null
                  ? 'Enter valid amount'
                  : null,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 24),

            // VAT Treatment
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: AppTheme.surface,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: AppTheme.cardBorder),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'VAT Treatment',
                    style: TextStyle(fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  SegmentedButton<VatTreatment>(
                    segments: const [
                      ButtonSegment(
                        value: VatTreatment.inclusive,
                        label: Text('Inclusive'),
                      ),
                      ButtonSegment(
                        value: VatTreatment.exclusive,
                        label: Text('Exclusive'),
                      ),
                      ButtonSegment(
                        value: VatTreatment.exempt,
                        label: Text('Exempt'),
                      ),
                    ],
                    selected: {_vatTreatment},
                    onSelectionChanged: (Set<VatTreatment> newSelection) {
                      setState(() {
                        _vatTreatment = newSelection.first;
                        _recalculateVat();
                      });
                    },
                    style: SegmentedButton.styleFrom(
                      selectedBackgroundColor: AppTheme.primary.withOpacity(
                        0.1,
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const Text(
                        'Calculated VAT:',
                        style: TextStyle(color: AppTheme.textSecondary),
                      ),
                      Text(
                        '£${_calculatedVat.toStringAsFixed(2)}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppTheme.vatPurple,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),

            DropdownButtonFormField<String>(
              initialValue: _selectedCategory,
              decoration: const InputDecoration(
                labelText: 'Category',
                prefixIcon: Icon(Icons.category),
              ),
              items: TaxConstants.hmrcExpenseCategories
                  .map(
                    (e) => DropdownMenuItem(
                      value: e['name']!,
                      child: Text(e['name']!),
                    ),
                  )
                  .toList(),
              onChanged: (val) => setState(() => _selectedCategory = val!),
            ),
            const SizedBox(height: 16),

            InkWell(
              onTap: () async {
                final date = await showDatePicker(
                  context: context,
                  initialDate: _selectedDate,
                  firstDate: DateTime(2000),
                  lastDate: DateTime.now(),
                );
                if (date != null) {
                  setState(() => _selectedDate = date);
                }
              },
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Date',
                  prefixIcon: Icon(Icons.calendar_today),
                ),
                child: Text(DateFormat('dd MMM yyyy').format(_selectedDate)),
              ),
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _supplierController,
              decoration: const InputDecoration(
                labelText: 'Supplier Name',
                prefixIcon: Icon(Icons.storefront),
              ),
              validator: (val) =>
                  val == null || val.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),

            TextFormField(
              controller: _descriptionController,
              decoration: const InputDecoration(
                labelText: 'Description (Optional)',
                prefixIcon: Icon(Icons.description),
              ),
            ),
            const SizedBox(height: 24),

            SwitchListTile(
              title: const Text('Business Expense'),
              subtitle: const Text('Turn off if personal'),
              value: _isBusiness,
              activeThumbColor: AppTheme.primary,
              onChanged: (val) => setState(() => _isBusiness = val),
              contentPadding: EdgeInsets.zero,
            ),

            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _saveExpense,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
              ),
              child: const Text('Save Expense'),
            ),
          ],
        ),
      ),
    );
  }
}
