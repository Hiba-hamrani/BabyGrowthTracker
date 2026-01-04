import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import 'package:drift/drift.dart' show Value;
import '../services/database_helper.dart';
import '../services/l10n.dart';

class AddBabyScreen extends ConsumerStatefulWidget {
  const AddBabyScreen({super.key});

  @override
  ConsumerState<AddBabyScreen> createState() => _AddBabyScreenState();
}

class _AddBabyScreenState extends ConsumerState<AddBabyScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  DateTime _selectedDate = DateTime.now();
  String _gender = 'M';

  Future<void> _pickDate() async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate,
      firstDate: DateTime(2000),
      lastDate: DateTime.now(),
    );
    if (picked != null && picked != _selectedDate) {
      setState(() {
        _selectedDate = picked;
      });
    }
  }

  void _saveBaby() async {
    if (_formKey.currentState!.validate()) {
      final database = ref.read(databaseProvider);
      
      try {
        await database.into(database.babies).insert(
          BabiesCompanion.insert(
            name: _nameController.text,
            birthDate: _selectedDate,
            gender: Value(_gender),
            isSynced: const Value(false),
          ),
        );

        if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(L10n.t(context, 'baby_added_success'))),
          );
          Navigator.pop(context);
        }
      } catch (e) {
         if (mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Erreur: $e')),
          );
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(L10n.t(context, 'new_baby_profile'))),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: L10n.t(context, 'name_or_firstname'),
                  border: const OutlineInputBorder(),
                  prefixIcon: const Icon(Icons.person),
                ),
                validator: (value) => value == null || value.isEmpty ? L10n.t(context, 'enter_name') : null,
              ),
              const SizedBox(height: 20),
              ListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(L10n.t(context, 'birth_date')),
                subtitle: Text(DateFormat('dd/MM/yyyy').format(_selectedDate)),
                trailing: const Icon(Icons.calendar_today),
                onTap: _pickDate,
              ),
              const Divider(),
              const SizedBox(height: 10),
              Text(L10n.t(context, 'gender')),
              RadioGroup<String>(
                groupValue: _gender,
                onChanged: (value) => setState(() => _gender = value!),
                child: Row(
                  children: [
                    Expanded(
                      child: RadioListTile<String>(
                        title: Text(L10n.t(context, 'boy')),
                        value: 'M',
                      ),
                    ),
                    Expanded(
                      child: RadioListTile<String>(
                        title: Text(L10n.t(context, 'girl')),
                        value: 'F',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: _saveBaby,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size.fromHeight(50),
                  backgroundColor: Theme.of(context).colorScheme.primary,
                  foregroundColor: Colors.white,
                ),
                child: Text(L10n.t(context, 'save')),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
