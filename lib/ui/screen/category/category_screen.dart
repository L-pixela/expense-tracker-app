import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/ui/screen/category/form/category_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracking/ui/screen/category/form/category_form_modal.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryProvider>();
    final categories = provider.categories;

    return Stack(
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Padding(
              padding: EdgeInsets.all(16),
              child: Text("Category List", style: TextStyle(fontSize: 20)),
            ),
            if (categories.state == AsyncValueState.loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (categories.state == AsyncValueState.error)
              Expanded(
                child: Center(child: Text('Error: ${categories.error}')),
              )
            else if (categories.data!.isEmpty)
              const Expanded(child: Center(child: Text("No categories found")))
            else
              Expanded(
                child: ListView.builder(
                  itemCount: categories.data!.length,
                  itemBuilder: (context, index) {
                    final cat = categories.data![index];
                    return CategoryListTile(
                      category: cat,
                      onEdit: () async {
                        final result = await showModalBottomSheet<bool>(
                          context: context,
                          isScrollControlled: true,
                          builder: (_) => CategoryFormModal(initial: cat),
                        );
                        if (result == true) {
                          provider.fetchCategories();
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(content: Text('Category updated')),
                          );
                        }
                      },
                      onDelete: () async {
                        final confirm = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text("Delete Category"),
                            content: Text(
                                "Are you sure you want to delete \"${cat.name}\"?"),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(false),
                                child: const Text("Cancel"),
                              ),
                              TextButton(
                                onPressed: () => Navigator.of(ctx).pop(true),
                                child: const Text("Delete",
                                    style: TextStyle(color: Colors.red)),
                              ),
                            ],
                          ),
                        );
                        if (confirm == true) {
                          await provider.deleteCategory(cat.id);
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text('Category "${cat.name}" deleted'),
                              action: SnackBarAction(
                                label: 'Undo',
                                onPressed: () async {
                                  await provider.addCategory(cat);
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    const SnackBar(
                                      content: Text('Undo successful'),
                                    ),
                                  );
                                },
                              ),
                            ),
                          );
                        }
                      },
                    );
                  },
                ),
              ),
          ],
        ),

        // FloatingActionButton
        Positioned(
          bottom: 16,
          right: 16,
          child: FloatingActionButton(
            onPressed: () async {
              final result = await showModalBottomSheet<bool>(
                context: context,
                isScrollControlled: true,
                builder: (_) => const CategoryFormModal(),
              );
              if (result == true) {
                provider.fetchCategories();
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('Category added')),
                );
              }
            },
            shape: const CircleBorder(),
            backgroundColor: Colors.blue,
            foregroundColor: Colors.white,
            child: const Icon(Icons.add),
          ),
        ),
      ],
    );
  }
}
