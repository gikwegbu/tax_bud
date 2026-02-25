import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:get_it/get_it.dart';
import 'package:isar/isar.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/features/settings/data/models/business_profile_model.dart';
import 'package:taxbud/core/utils/hmrc_tax_year.dart';

class BusinessSetupScreen extends StatefulWidget {
  const BusinessSetupScreen({super.key});

  @override
  State<BusinessSetupScreen> createState() => _BusinessSetupScreenState();
}

class _BusinessSetupScreenState extends State<BusinessSetupScreen> {
  final _formKey = GlobalKey<FormState>();

  final _nameController = TextEditingController();
  final _vatNumberController = TextEditingController();
  final _flatRateController = TextEditingController();
  final _hourlyRateController = TextEditingController();

  String _businessType = 'Sole Trader';
  bool _isVatRegistered = false;
  String _vatScheme = 'Standard';
  final DateTime _taxYearStart = HmrcTaxYear.getTaxYearStart(DateTime.now());

  Future<void> _saveProfile() async {
    if (_formKey.currentState!.validate()) {
      final isar = GetIt.I<Isar>();

      final profile = BusinessProfileModel()
        ..name = _nameController.text
        ..type = _businessType
        ..isVatRegistered = _isVatRegistered
        ..vatNumber = _isVatRegistered ? _vatNumberController.text : null
        ..vatScheme = _isVatRegistered ? _vatScheme : null
        ..flatRatePercentage = _vatScheme == 'Flat Rate'
            ? double.tryParse(_flatRateController.text)
            : null
        ..taxYearStart = _taxYearStart
        ..defaultHourlyRate = double.tryParse(_hourlyRateController.text);

      await isar.writeTxn(() async {
        await isar.businessProfileModels.put(profile);
      });

      if (mounted) {
        context.go('/dashboard');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Business Profile Setup')),
      body: Form(
        key: _formKey,
        child: ListView(
          padding: const EdgeInsets.all(24.0),
          children: [
            TextFormField(
              controller: _nameController,
              decoration: const InputDecoration(
                labelText: 'Business or Trading Name',
                prefixIcon: Icon(Icons.business),
              ),
              validator: (val) =>
                  val == null || val.isEmpty ? 'Required' : null,
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: _businessType,
              decoration: const InputDecoration(
                labelText: 'Business Type',
                prefixIcon: Icon(Icons.category),
              ),
              items: [
                'Sole Trader',
                'Limited Company',
                'Partnership',
              ].map((e) => DropdownMenuItem(value: e, child: Text(e))).toList(),
              onChanged: (val) => setState(() => _businessType = val!),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: _hourlyRateController,
              decoration: const InputDecoration(
                labelText: 'Default Hourly/Day Rate (£)',
                prefixIcon: Icon(Icons.payments),
              ),
              keyboardType: const TextInputType.numberWithOptions(
                decimal: true,
              ),
            ),
            const SizedBox(height: 24),

            // VAT Setup Section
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
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: const Text('VAT Registered?'),
                    subtitle: const Text(
                      'Toggle if you are registered for UK VAT',
                    ),
                    value: _isVatRegistered,
                    activeThumbColor: AppTheme.primary,
                    onChanged: (val) {
                      setState(() {
                        _isVatRegistered = val;
                      });
                    },
                  ),

                  if (_isVatRegistered) ...[
                    const SizedBox(height: 16),
                    TextFormField(
                      controller: _vatNumberController,
                      decoration: const InputDecoration(
                        labelText: 'VAT Registration Number',
                      ),
                      validator: (val) => val == null || val.isEmpty
                          ? 'Required for VAT'
                          : null,
                    ),
                    const SizedBox(height: 16),
                    DropdownButtonFormField<String>(
                      initialValue: _vatScheme,
                      decoration: const InputDecoration(
                        labelText: 'VAT Scheme',
                      ),
                      items: ['Standard', 'Flat Rate', 'Cash Accounting']
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                      onChanged: (val) => setState(() => _vatScheme = val!),
                    ),
                    if (_vatScheme == 'Flat Rate') ...[
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: _flatRateController,
                        decoration: const InputDecoration(
                          labelText: 'Flat Rate Percentage (%)',
                        ),
                        keyboardType: const TextInputType.numberWithOptions(
                          decimal: true,
                        ),
                        validator: (val) =>
                            val == null || val.isEmpty ? 'Required' : null,
                      ),
                    ],
                  ],
                ],
              ),
            ),

            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: _saveProfile,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 56),
              ),
              child: const Text('Complete Setup'),
            ),
          ],
        ),
      ),
    );
  }
}
