import 'package:flutter/material.dart';
import 'package:isar/isar.dart';
import 'package:get_it/get_it.dart';

import 'package:taxbud/core/theme/app_theme.dart';
import 'package:taxbud/features/categories/data/models/category_model.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final Isar _isar = GetIt.I<Isar>();
  List<CategoryModel> _categories = [];
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final cats = await _isar.categoryModels.where().findAll();
    setState(() {
      _categories = cats;
      _isLoading = false;
    });
  }

  Future<void> _showAddCategoryDialog() async {
    final nameController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    await showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Custom Category'),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: nameController,
            decoration: const InputDecoration(labelText: 'Category Name'),
            validator: (v) => v!.isEmpty ? 'Required' : null,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () async {
              if (formKey.currentState!.validate()) {
                final cat = CategoryModel()
                  ..name = nameController.text
                  ..icon = 'custom'
                  ..color =
                      '#805AD5' // VAT purple default
                  ..hmrcClassification = 'Other Expenses'
                  ..isCustom = true;

                await _isar.writeTxn(() async {
                  await _isar.categoryModels.put(cat);
                });
                if (mounted) {
                  Navigator.pop(context);
                  _loadCategories();
                }
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      appBar: AppBar(title: const Text('Categories')),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : ListView.separated(
              padding: const EdgeInsets.all(16),
              itemCount: _categories.length,
              separatorBuilder: (_, __) => const SizedBox(height: 8),
              itemBuilder: (context, index) {
                final val = _categories[index];
                return ListTile(
                  tileColor: AppTheme.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                    side: const BorderSide(color: AppTheme.cardBorder),
                  ),
                  leading: CircleAvatar(
                    backgroundColor: AppTheme.primary.withOpacity(0.1),
                    child: val.isCustom
                        ? const Icon(Icons.star, color: AppTheme.primary)
                        : const Icon(Icons.category, color: AppTheme.primary),
                  ),
                  title: Text(
                    val.name,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                  subtitle: Text(
                    'HMRC: ${val.hmrcClassification}',
                    style: const TextStyle(fontSize: 12),
                  ),
                  trailing: val.isCustom
                      ? IconButton(
                          icon: const Icon(
                            Icons.delete,
                            color: AppTheme.expenseRed,
                          ),
                          onPressed: () async {
                            await _isar.writeTxn(() async {
                              await _isar.categoryModels.delete(val.id);
                            });
                            _loadCategories();
                          },
                        )
                      : const Icon(
                          Icons.lock,
                          size: 16,
                          color: AppTheme.textSecondary,
                        ), // Default categories shouldn't be deleted easily
                );
              },
            ),
      floatingActionButton: FloatingActionButton(
        onPressed: _showAddCategoryDialog,
        child: const Icon(Icons.add),
      ),
    );
  }
}
