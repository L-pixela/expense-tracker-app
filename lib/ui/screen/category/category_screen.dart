import 'package:flutter/material.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/data/repository/category_repository.dart';
import 'package:expense_tracking/data/local/local_category_repository.dart';

class CategoryScreen extends StatefulWidget {
  const CategoryScreen({super.key});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final CategoryRepository _repo = LocalCategoryRepository();
  List<Category> _categories = [];

  @override
  void initState() {
    super.initState();
    _loadCategories();
  }

  Future<void> _loadCategories() async {
    final data = await _repo.getCategories();
    setState(() {
      _categories = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.blue[50],
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              "Category List",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
          ),
          Expanded(
            child: _categories.isEmpty
                ? const Center(child: Text("No categories found"))
                : ListView.builder(
                    itemCount: _categories.length,
                    itemBuilder: (context, index) {
                      final cat = _categories[index];
                      return Card(
                        child: ListTile(
                          title: Text(cat.name),
                          subtitle: Text("Created: ${cat.createdAt}"),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
