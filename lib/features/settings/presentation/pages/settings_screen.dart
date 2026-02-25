import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:local_auth/local_auth.dart';
import 'package:go_router/go_router.dart';
import 'package:isar/isar.dart';
import 'package:get_it/get_it.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/features/settings/data/models/business_profile_model.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  final _storage = const FlutterSecureStorage();
  final _localAuth = LocalAuthentication();

  bool _biometricEnabled = false;
  BusinessProfileModel? _profile;
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadSettings();
  }

  Future<void> _loadSettings() async {
    final bioSetting = await _storage.read(key: 'biometric_enabled');
    final isar = GetIt.I<Isar>();
    final profile = await isar.businessProfileModels.where().findFirst();

    setState(() {
      _biometricEnabled = bioSetting == 'true';
      _profile = profile;
      _isLoading = false;
    });
  }

  Future<void> _toggleBiometrics(bool value) async {
    if (value) {
      final canCheckBiometrics = await _localAuth.canCheckBiometrics;
      final isDeviceSupported = await _localAuth.isDeviceSupported();

      if (!canCheckBiometrics || !isDeviceSupported) {
        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Device does not support biometrics')),
          );
        }
        return;
      }

      try {
        final authenticated = await _localAuth.authenticate(
          localizedReason: 'Enable Biometric Lock for TaxBud',
          options: const AuthenticationOptions(stickyAuth: true),
        );

        if (authenticated) {
          await _storage.write(key: 'biometric_enabled', value: 'true');
          setState(() => _biometricEnabled = true);
        }
      } catch (e) {
        debugPrint('Auth error: $e');
      }
    } else {
      await _storage.write(key: 'biometric_enabled', value: 'false');
      setState(() => _biometricEnabled = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Settings & Profile')),
      body: ListView(
        children: [
          _buildProfileSection(),
          const Divider(),
          _buildSettingsSection(),
        ],
      ),
    );
  }

  Widget _buildProfileSection() {
    return Container(
      color: AppTheme.surface,
      padding: const EdgeInsets.all(24),
      child: Column(
        children: [
          CircleAvatar(
            radius: 40,
            backgroundColor: AppTheme.primary.withOpacity(0.1),
            child: Text(
              _profile?.name.substring(0, 1).toUpperCase() ?? 'B',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: AppTheme.primary,
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            _profile?.name ?? 'Business Name',
            style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          Text(
            _profile?.type ?? 'Sole Trader',
            style: const TextStyle(color: AppTheme.textSecondary),
          ),
          const SizedBox(height: 24),
          OutlinedButton.icon(
            icon: const Icon(Icons.edit),
            label: const Text('Edit Business Profile'),
            onPressed: () => context.push('/setup'),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'APP SETTINGS',
            style: TextStyle(
              color: AppTheme.textSecondary,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
        ListTile(
          leading: const Icon(Icons.category, color: AppTheme.primary),
          title: const Text('Manage Categories'),
          subtitle: const Text('Add or remove expense categories'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => context.push('/categories'),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.fingerprint, color: AppTheme.primary),
          title: const Text('Biometric Lock'),
          subtitle: const Text('Require FaceID/TouchID on app open'),
          trailing: Switch(
            value: _biometricEnabled,
            onChanged: _toggleBiometrics,
            activeThumbColor: AppTheme.primary,
          ),
        ),
        const Divider(),
        ListTile(
          leading: const Icon(Icons.download, color: AppTheme.primary),
          title: const Text('Export Data'),
          subtitle: const Text('Export all financial data locally'),
          trailing: const Icon(Icons.chevron_right),
          onTap: () {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text('Export functionality ready in next build'),
              ),
            );
          },
        ),
        const Divider(),
        const Padding(
          padding: EdgeInsets.all(16.0),
          child: Text(
            'App Version 1.0.0 (Build 1)',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
