import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/ui/provider/async_value.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/widgets/dialog/app_delete_dialog.dart';
import 'package:expense_tracking/widgets/app_button/app_button.dart';
import 'package:expense_tracking/utils/category_helper.dart';
import 'package:expense_tracking/widgets/pagination/paginated_list_view.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:expense_tracking/ui/screen/category/form/category_form_modal.dart';

class CategoryScreen extends StatelessWidget {
  const CategoryScreen({super.key});

  // Fallback icons for categories without custom icons
  IconData _getCategoryIcon(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'supermarket':
      case 'groceries':
      case 'food':
        return Icons.shopping_cart;
      case 'rent':
      case 'mortgage':
        return Icons.home;
      case 'utilities':
      case 'electricity':
        return Icons.bolt;
      case 'transportation':
      case 'transport':
        return Icons.directions_bus;
      case 'insurance':
        return Icons.shield;
      case 'entertainment':
      case 'movie':
        return Icons.movie;
      case 'shopping':
      case 'clothing':
        return Icons.shopping_bag;
      default:
        return Icons.category;
    }
  }

  // Fallback colors for categories without custom colors
  Color _getCategoryColor(String categoryName) {
    switch (categoryName.toLowerCase()) {
      case 'supermarket':
      case 'groceries':
      case 'food':
        return Colors.orange;
      case 'rent':
      case 'mortgage':
        return Colors.brown;
      case 'utilities':
      case 'electricity':
        return Colors.yellow.shade700;
      case 'transportation':
      case 'transport':
        return Colors.green;
      case 'insurance':
        return Colors.red;
      case 'entertainment':
      case 'movie':
        return Colors.indigo;
      case 'shopping':
      case 'clothing':
        return Colors.cyan;
      default:
        return Colors.blue;
    }
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<CategoryProvider>();
    final categories = provider.categories;

    // Check if this screen was pushed (has a Navigator to pop)
    final canPop = Navigator.of(context).canPop();

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Header with greeting and add button
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      if (canPop)
                        IconButton(
                          icon: Icon(Icons.arrow_back, color: Colors.black87),
                          onPressed: () => Navigator.pop(context),
                          padding: EdgeInsets.zero,
                          constraints: BoxConstraints(),
                        ),
                      if (canPop) const SizedBox(width: 8),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Text(
                                "Categories! ",
                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text("📁", style: TextStyle(fontSize: 24)),
                            ],
                          ),
                          const SizedBox(height: 4),
                          Text(
                            "Organize your expenses",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey[600],
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                  AppButton(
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
                    label: "Add Category",
                    width: 130,
                    height: 40,
                    borderRadius: 10,
                    color: Colors.blue,
                    textColor: Colors.white,
                  ),
                ],
              ),
            ),

            // Category List
            if (categories.state == AsyncValueState.loading)
              const Expanded(child: Center(child: CircularProgressIndicator()))
            else if (categories.state == AsyncValueState.error)
              Expanded(
                child: Center(
                  child: Text(
                    'Error: ${categories.error}',
                    style: TextStyle(color: Colors.red.shade700),
                  ),
                ),
              )
            else if (categories.data!.isEmpty)
              const Expanded(
                child: Center(
                  child: Text(
                    "No categories found",
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ),
              )
            else
              Expanded(
                child: PaginatedListView<Category>(
                  items: provider.paginationState.items.cast<Category>(),
                  hasMore: provider.paginationState.hasMore,
                  isLoading: provider.paginationState.isLoading,
                  onLoadMore: provider.loadMoreCategories,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemBuilder: (context, cat, index) {
                    final category = cat as Category;
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: InkWell(
                        onTap: () async {
                          final result = await showModalBottomSheet<bool>(
                            context: context,
                            isScrollControlled: true,
                            builder: (_) =>
                                CategoryFormModal(initial: category),
                          );
                          if (result == true) {
                            provider.fetchCategories();
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Category updated')),
                            );
                          }
                        },
                        onLongPress: () async {
                          final confirm = await showDialog<bool>(
                            context: context,
                            builder: (ctx) => AppDeleteDialog(
                              title: "Category",
                              label: category.name,
                            ),
                          );
                          if (confirm == true) {
                            await provider.deleteCategory(category.id);
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content:
                                    Text('Category "${category.name}" deleted'),
                                action: SnackBarAction(
                                  label: 'Undo',
                                  onPressed: () async {
                                    await provider.addCategory(category);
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
                        borderRadius: BorderRadius.circular(12),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade50,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            children: [
                              // Category Icon
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: (category.color != null
                                          ? CategoryHelper.intToColor(
                                              category.color)!
                                          : _getCategoryColor(category.name))
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  category.icon != null
                                      ? CategoryHelper.stringToIcon(
                                          category.icon)!
                                      : _getCategoryIcon(category.name),
                                  color: category.color != null
                                      ? CategoryHelper.intToColor(
                                          category.color)
                                      : _getCategoryColor(category.name),
                                  size: 24,
                                ),
                              ),
                              Container(
                                width: 48,
                                height: 48,
                                decoration: BoxDecoration(
                                  color: (cat.color != null
                                          ? CategoryHelper.intToColor(
                                              cat.color)!
                                          : _getCategoryColor(cat.name))
                                      .withOpacity(0.1),
                                  borderRadius: BorderRadius.circular(12),
                                ),
                                child: Icon(
                                  cat.icon != null
                                      ? CategoryHelper.stringToIcon(cat.icon)!
                                      : _getCategoryIcon(cat.name),
                                  color: cat.color != null
                                      ? CategoryHelper.intToColor(cat.color)
                                      : _getCategoryColor(cat.name),
                                  size: 24,
                                ),
                              ),
                              const SizedBox(width: 12),
                              // Category Name
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      cat.name,
                                      style: const TextStyle(
                                        fontSize: 15,
                                        fontWeight: FontWeight.w600,
                                        color: Colors.black87,
                                      ),
                                      maxLines: 1,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      'Category',
                                      style: TextStyle(
                                        fontSize: 13,
                                        color: Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              // Arrow Icon
                              Icon(
                                Icons.chevron_right,
                                color: Colors.grey.shade400,
                                size: 24,
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
