import 'package:flutter/material.dart';
import 'package:expense_tracking/models/category.dart';

class CategoryForm extends StatefulWidget {
  final Category? initial;
  final void Function(Category category) onSubmit;

  const CategoryForm({
    super.key,
    this.initial,
    required this.onSubmit,
  });

  @override
  State<CategoryForm> createState() => _CategoryFormState();
}

class _CategoryFormState extends State<CategoryForm> {
  final _formKey = GlobalKey<FormState>();
  late String name;

  @override
  void initState() {
    super.initState();
    name = widget.initial?.name ?? '';
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final category = Category(
        id: widget.initial?.id ?? DateTime.now().millisecondsSinceEpoch,
        name: name,
        createdAt: widget.initial?.createdAt ?? DateTime.now(),
        updatedAt: widget.initial != null ? DateTime.now() : null,
      );

      widget.onSubmit(category);
      // Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        runSpacing: 16,
        children: [
          TextFormField(
            initialValue: name,
            decoration: const InputDecoration(labelText: 'Category Name'),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Category name is required';
              }
              return null;
            },
            onSaved: (value) => name = value!.trim(),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: ElevatedButton(
              onPressed: _submitForm,
              child: const Text('Save'),
            ),
          ),
        ],
      ),
    );
  }
}
