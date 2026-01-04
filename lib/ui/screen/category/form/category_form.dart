import 'package:expense_tracking/widgets/app_button/app_button.dart';
import 'package:flutter/material.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/utils/category_helper.dart';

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
  int? selectedColor;
  String? selectedIcon;

  @override
  void initState() {
    super.initState();
    name = widget.initial?.name ?? '';
    selectedColor = widget.initial?.color;
    selectedIcon = widget.initial?.icon;
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      _formKey.currentState!.save();

      final category = Category(
        id: widget.initial?.id ?? DateTime.now().millisecondsSinceEpoch,
        name: name,
        color: selectedColor,
        icon: selectedIcon,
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
          // Color Picker Label
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Color (Optional)',
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: Color(0xFF808080),
              ),
            ),
          ),
          // Color Picker
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...CategoryHelper.categoryColors.entries.take(10).map((entry) {
                final color = Color(entry.value);
                final isSelected = selectedColor == entry.value;
                return InkWell(
                  onTap: () => setState(() => selectedColor = entry.value),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: color,
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: isSelected ? Colors.black : Colors.transparent,
                        width: 3,
                      ),
                    ),
                    child: isSelected
                        ? const Icon(Icons.check, color: Colors.white, size: 20)
                        : null,
                  ),
                );
              }),
              // Clear color button
              if (selectedColor != null)
                InkWell(
                  onTap: () => setState(() => selectedColor = null),
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    width: 40,
                    height: 40,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.grey.shade400, width: 2),
                    ),
                    child:
                        const Icon(Icons.clear, color: Colors.grey, size: 20),
                  ),
                ),
            ],
          ),
          // Icon Picker Label
          const Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Icon (Optional)',
              style: TextStyle(
                fontWeight: FontWeight.normal,
                fontSize: 12,
                color: Color(0xFF808080),
              ),
            ),
          ),
          // Icon Picker
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              ...CategoryHelper.expenseIcons.entries.take(12).map((entry) {
                final iconString = CategoryHelper.iconToString(entry.value);
                final isSelected = selectedIcon == iconString;
                return InkWell(
                  onTap: () => setState(() => selectedIcon = iconString),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: isSelected
                          ? (selectedColor != null
                              ? CategoryHelper.intToColor(selectedColor)!
                                  .withOpacity(0.2)
                              : Colors.blue.withOpacity(0.2))
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(
                        color: isSelected
                            ? (selectedColor != null
                                ? CategoryHelper.intToColor(selectedColor)!
                                : Colors.blue)
                            : Colors.transparent,
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      entry.value,
                      color: isSelected
                          ? (selectedColor != null
                              ? CategoryHelper.intToColor(selectedColor)
                              : Colors.blue)
                          : Colors.grey.shade600,
                      size: 22,
                    ),
                  ),
                );
              }),
              // Clear icon button
              if (selectedIcon != null)
                InkWell(
                  onTap: () => setState(() => selectedIcon = null),
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 45,
                    height: 45,
                    decoration: BoxDecoration(
                      color: Colors.grey.shade200,
                      borderRadius: BorderRadius.circular(8),
                      border: Border.all(color: Colors.grey.shade400, width: 2),
                    ),
                    child:
                        const Icon(Icons.clear, color: Colors.grey, size: 20),
                  ),
                ),
            ],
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
