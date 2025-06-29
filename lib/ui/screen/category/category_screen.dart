import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracking/ui/screen/category/form/category_form_modal.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryProvider>();
    final categories = provider.categories;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.all(16),
          child: Text("Category List", style: TextStyle(fontSize: 20)),
        ),
        if (categories.state == AsyncValueState.loading)
          const Center(child: CircularProgressIndicator())
        else if (categories.state == AsyncValueState.error)
          Center(child: Text('Error: ${categories.error}'))
        else if (categories.data!.isEmpty)
          const Center(child: Text("No categories found"))
        else
          Expanded(
            child: ListView.builder(
              itemCount: categories.data!.length,
              itemBuilder: (context, index) {
                final cat = categories.data![index];
                return Card(
                  child: ListTile(
                    title: Text(cat.name),
                    subtitle: Text("Created: ${cat.createdAt}"),
                    onTap: () => showModalBottomSheet(
                      context: context,
                      isScrollControlled: true,
                      builder: (_) => CategoryFormModal(initial: cat),
                    ),
                  ),
                );
              },
            ),
          ),
        FloatingActionButton(
          onPressed: () => showModalBottomSheet(
            context: context,
            isScrollControlled: true,
            builder: (_) => const CategoryFormModal(),
          ),
          shape: const CircleBorder(),
          backgroundColor: Colors.blue,
          hoverColor: Colors.lightBlueAccent,
          elevation: 10,
          child: const Icon(Icons.add, color: Colors.white),
        ),
      ],
    );
  }
}
