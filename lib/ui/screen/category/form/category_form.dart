import 'package:expense_tracking/widgets/app_button/app_button.dart';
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
    }
  }

  @override
  Widget build(BuildContext context) {
    return Form(
      key: _formKey,
      child: Wrap(
        runSpacing: 16,
        children: [
          // Form Title
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Text(
                  widget.initial == null ? 'Add Category' : 'Edit Category',
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.bold,
                      ),
                ),
              ),
              IconButton(
                icon: const Icon(Icons.close),
                onPressed: () => Navigator.of(context).pop(),
                tooltip: 'Close',
              ),
            ],
          ),
          // // FormcField Label
          Align(
            alignment: Alignment.centerLeft,
            child: const Text(
              'Category Name',
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: Color(0xFF808080),
              ),
            ),
          ),
          // Form Field
          TextFormField(
            initialValue: name,
            decoration: const InputDecoration(
              hintText: "Category Name",
              border: OutlineInputBorder(),
            ),
            validator: (value) {
              if (value == null || value.trim().isEmpty) {
                return 'Category name is required';
              }
              return null;
            },
            onSaved: (value) => name = value!.trim(),
          ),
          // Form Submit button
          SizedBox(
            width: double.infinity,
            child: AppButton(
              onPressed: _submitForm,
              label: "Save Category",
            ),
          ),
        ],
      ),
    );
  }
}
