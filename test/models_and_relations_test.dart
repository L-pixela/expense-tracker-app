import 'package:flutter_test/flutter_test.dart';
import 'package:expense_tracking/models/category.dart';
import 'package:expense_tracking/models/expense.dart';
import 'package:expense_tracking/data/dto/category_dto.dart';
import 'package:expense_tracking/data/dto/expense_dto.dart';
import 'package:expense_tracking/data/mock_repo/mock_category_repo.dart';
import 'package:expense_tracking/data/mock_repo/mock_expense_repo.dart';
import 'package:expense_tracking/data/data/dummy_data/category_dummy.dart';
import 'package:expense_tracking/data/data/dummy_data/expense_dummy.dart';

void main() {
  group('Model Tests', () {
    group('Category Model', () {
      test('should create category with required fields', () {
        final category = Category(
          id: 'test_id',
          name: 'Test Category',
          createdAt: DateTime(2024, 1, 1),
        );

        expect(category.id, 'test_id');
        expect(category.name, 'Test Category');
        expect(category.createdAt, DateTime(2024, 1, 1));
        expect(category.updatedAt, null);
      });

      test('should create category with optional updatedAt', () {
        final updatedAt = DateTime(2024, 1, 2);
        final category = Category(
          id: 'test_id',
          name: 'Test Category',
          createdAt: DateTime(2024, 1, 1),
          updatedAt: updatedAt,
        );

        expect(category.updatedAt, updatedAt);
      });

      test('should create copy with updated fields', () {
        final original = Category(
          id: 'test_id',
          name: 'Original Name',
          createdAt: DateTime(2024, 1, 1),
        );

        final updated = original.copyWith(
          name: 'Updated Name',
          updatedAt: DateTime(2024, 1, 2),
        );

        expect(updated.id, original.id);
        expect(updated.name, 'Updated Name');
        expect(updated.createdAt, original.createdAt);
        expect(updated.updatedAt, DateTime(2024, 1, 2));
      });

      test('should create copy with partial updates', () {
        final original = Category(
          id: 'test_id',
          name: 'Original Name',
          createdAt: DateTime(2024, 1, 1),
        );

        final updated = original.copyWith(name: 'Updated Name');

        expect(updated.id, original.id);
        expect(updated.name, 'Updated Name');
        expect(updated.createdAt, original.createdAt);
        expect(updated.updatedAt, original.updatedAt);
      });
    });

    group('Expense Model', () {
      test('should create expense with required fields', () {
        final expense = Expense(
          id: 'exp_001',
          amount: 25.50,
          date: DateTime(2024, 1, 1),
          categoryId: 'cat_food',
          createdAt: DateTime(2024, 1, 1),
        );

        expect(expense.id, 'exp_001');
        expect(expense.amount, 25.50);
        expect(expense.date, DateTime(2024, 1, 1));
        expect(expense.categoryId, 'cat_food');
        expect(expense.createdAt, DateTime(2024, 1, 1));
        expect(expense.note, null);
        expect(expense.updatedAt, null);
      });

      test('should create expense with optional fields', () {
        final expense = Expense(
          id: 'exp_001',
          note: 'Lunch expense',
          amount: 25.50,
          date: DateTime(2024, 1, 1),
          categoryId: 'cat_food',
          createdAt: DateTime(2024, 1, 1),
          updatedAt: DateTime(2024, 1, 2),
        );

        expect(expense.note, 'Lunch expense');
        expect(expense.updatedAt, DateTime(2024, 1, 2));
      });

      test('should create copy with updated fields', () {
        final original = Expense(
          id: 'exp_001',
          amount: 25.50,
          date: DateTime(2024, 1, 1),
          categoryId: 'cat_food',
          createdAt: DateTime(2024, 1, 1),
        );

        final updated = original.copyWith(
          amount: 30.00,
          note: 'Updated note',
          updatedAt: DateTime(2024, 1, 2),
        );

        expect(updated.id, original.id);
        expect(updated.amount, 30.00);
        expect(updated.note, 'Updated note');
        expect(updated.date, original.date);
        expect(updated.categoryId, original.categoryId);
        expect(updated.createdAt, original.createdAt);
        expect(updated.updatedAt, DateTime(2024, 1, 2));
      });
    });
  });

  group('Model Relations Tests', () {
    test('should verify expense-category relationship integrity', () {
      // Create categories
      final foodCategory = Category(
        id: 'cat_food',
        name: 'Food',
        createdAt: DateTime(2024, 1, 1),
      );

      final transportCategory = Category(
        id: 'cat_transport',
        name: 'Transport',
        createdAt: DateTime(2024, 1, 1),
      );

      // Create expenses with category references
      final foodExpense = Expense(
        id: 'exp_001',
        amount: 25.50,
        date: DateTime(2024, 1, 1),
        categoryId: foodCategory.id,
        createdAt: DateTime(2024, 1, 1),
      );

      final transportExpense = Expense(
        id: 'exp_002',
        amount: 15.00,
        date: DateTime(2024, 1, 1),
        categoryId: transportCategory.id,
        createdAt: DateTime(2024, 1, 1),
      );

      // Verify relationships
      expect(foodExpense.categoryId, foodCategory.id);
      expect(transportExpense.categoryId, transportCategory.id);
      expect(foodExpense.categoryId, isNot(transportCategory.id));
    });

    test('should group expenses by category', () {
      final categories = dummyCategories;
      final expenses = dummyExpenses;

      // Group expenses by category
      final expensesByCategory = <String, List<Expense>>{};
      for (final expense in expenses) {
        expensesByCategory
            .putIfAbsent(expense.categoryId, () => [])
            .add(expense);
      }

      // Verify grouping
      expect(expensesByCategory['cat_food'], isNotNull);
      expect(expensesByCategory['cat_transport'], isNotNull);
      expect(expensesByCategory['cat_entertainment'], isNotNull);

      // Verify food category has 2 expenses
      expect(expensesByCategory['cat_food']!.length, 2);
      expect(expensesByCategory['cat_transport']!.length, 1);
      expect(expensesByCategory['cat_entertainment']!.length, 1);
    });

    test('should calculate total expenses by category', () {
      final expenses = dummyExpenses;

      // Calculate totals by category
      final totalsByCategory = <String, double>{};
      for (final expense in expenses) {
        totalsByCategory[expense.categoryId] =
            (totalsByCategory[expense.categoryId] ?? 0) + expense.amount;
      }

      // Verify totals
      expect(totalsByCategory['cat_food'], 27.40); // 8.50 + 18.90
      expect(totalsByCategory['cat_transport'], 3.75);
      expect(totalsByCategory['cat_entertainment'], 12.00);
    });

    test('should find expenses for specific category', () {
      final expenses = dummyExpenses;
      final foodExpenses =
          expenses.where((e) => e.categoryId == 'cat_food').toList();

      expect(foodExpenses.length, 2);
      expect(foodExpenses.every((e) => e.categoryId == 'cat_food'), true);
    });
  });

  group('DTO Tests', () {
    group('CategoryDto', () {
      test('should convert category to JSON', () {
        final category = Category(
          id: 'test_id',
          name: 'Test Category',
          createdAt: DateTime(2024, 1, 1, 12, 0, 0),
          updatedAt: DateTime(2024, 1, 2, 12, 0, 0),
        );

        final json = CategoryDto.toJson(category);

        expect(json['id'], 'test_id');
        expect(json['name'], 'Test Category');
        expect(json['createdAt'], '2024-01-01T12:00:00.000');
        expect(json['updatedAt'], '2024-01-02T12:00:00.000');
      });

      test('should convert JSON to category', () {
        final json = {
          'id': 'test_id',
          'name': 'Test Category',
          'createdAt': '2024-01-01T12:00:00.000',
          'updatedAt': '2024-01-02T12:00:00.000',
        };

        final category = CategoryDto.fromJson(json);

        expect(category.id, 'test_id');
        expect(category.name, 'Test Category');
        expect(category.createdAt, DateTime(2024, 1, 1, 12, 0, 0));
        expect(category.updatedAt, DateTime(2024, 1, 2, 12, 0, 0));
      });

      test('should handle null updatedAt in JSON', () {
        final json = {
          'id': 'test_id',
          'name': 'Test Category',
          'createdAt': '2024-01-01T12:00:00.000',
          'updatedAt': null,
        };

        final category = CategoryDto.fromJson(json);

        expect(category.updatedAt, null);
      });

      test('should handle null updatedAt in model', () {
        final category = Category(
          id: 'test_id',
          name: 'Test Category',
          createdAt: DateTime(2024, 1, 1, 12, 0, 0),
        );

        final json = CategoryDto.toJson(category);

        expect(json['updatedAt'], null);
      });
    });

    group('ExpenseDto', () {
      test('should convert expense to JSON', () {
        final expense = Expense(
          id: 'exp_001',
          note: 'Test expense',
          amount: 25.50,
          date: DateTime(2024, 1, 1, 12, 0, 0),
          categoryId: 'cat_food',
          createdAt: DateTime(2024, 1, 1, 12, 0, 0),
          updatedAt: DateTime(2024, 1, 2, 12, 0, 0),
        );

        final json = ExpenseDto.toJson(expense);

        expect(json['id'], 'exp_001');
        expect(json['note'], 'Test expense');
        expect(json['amount'], 25.50);
        expect(json['date'], '2024-01-01T12:00:00.000');
        expect(json['category_id'], 'cat_food');
        expect(json['createdAt'], '2024-01-01T12:00:00.000');
        expect(json['updatedAt'], '2024-01-02T12:00:00.000');
      });

      test('should convert JSON to expense', () {
        final json = {
          'id': 'exp_001',
          'note': 'Test expense',
          'amount': 25.50,
          'date': '2024-01-01T12:00:00.000',
          'category_id': 'cat_food',
          'createdAt': '2024-01-01T12:00:00.000',
          'updatedAt': '2024-01-02T12:00:00.000',
        };

        final expense = ExpenseDto.fromJson(json);

        expect(expense.id, 'exp_001');
        expect(expense.note, 'Test expense');
        expect(expense.amount, 25.50);
        expect(expense.date, DateTime(2024, 1, 1, 12, 0, 0));
        expect(expense.categoryId, 'cat_food');
        expect(expense.createdAt, DateTime(2024, 1, 1, 12, 0, 0));
        expect(expense.updatedAt, DateTime(2024, 1, 2, 12, 0, 0));
      });

      test('should handle null note and updatedAt', () {
        final json = {
          'id': 'exp_001',
          'note': null,
          'amount': 25.50,
          'date': '2024-01-01T12:00:00.000',
          'category_id': 'cat_food',
          'createdAt': '2024-01-01T12:00:00.000',
          'updatedAt': null,
        };

        final expense = ExpenseDto.fromJson(json);

        expect(expense.note, null);
        expect(expense.updatedAt, null);
      });

      test('should handle integer amount in JSON', () {
        final json = {
          'id': 'exp_001',
          'note': 'Test expense',
          'amount': 25, // Integer instead of double
          'date': '2024-01-01T12:00:00.000',
          'category_id': 'cat_food',
          'createdAt': '2024-01-01T12:00:00.000',
          'updatedAt': null,
        };

        final expense = ExpenseDto.fromJson(json);

        expect(expense.amount, 25.0); // Should be converted to double
      });
    });
  });

  group('Mock Repository Tests', () {
    group('MockCategoryRepo', () {
      late MockCategoryRepo mockRepo;

      setUp(() {
        mockRepo = MockCategoryRepo();
      });

      test('should return all categories', () async {
        final categories = await mockRepo.getCategories();

        expect(categories.length, dummyCategories.length);
        expect(categories, containsAll(dummyCategories));
      });

      test('should add new category', () async {
        final newCategory = Category(
          id: 'new_cat',
          name: 'New Category',
          createdAt: DateTime.now(),
        );

        await mockRepo.addCategory(newCategory);
        final categories = await mockRepo.getCategories();

        expect(categories.length, dummyCategories.length + 1);
        expect(categories, contains(newCategory));
      });

      test('should update existing category', () async {
        final originalCategory = dummyCategories.first;
        final updatedCategory = originalCategory.copyWith(
          name: 'Updated Name',
          updatedAt: DateTime.now(),
        );

        await mockRepo.updateCategory(updatedCategory);
        final categories = await mockRepo.getCategories();

        final foundCategory =
            categories.firstWhere((c) => c.id == originalCategory.id);
        expect(foundCategory.name, 'Updated Name');
        expect(foundCategory.updatedAt, isNotNull);
      });

      test('should delete category', () async {
        final categoryToDelete = dummyCategories.first;

        await mockRepo.deleteCategory(categoryToDelete.id);
        final categories = await mockRepo.getCategories();

        expect(categories.length, dummyCategories.length - 1);
        expect(categories, isNot(contains(categoryToDelete)));
      });
    });

    group('MockExpenseRepo', () {
      late MockExpenseRepo mockRepo;

      setUp(() {
        mockRepo = MockExpenseRepo();
      });

      test('should return all expenses', () async {
        final expenses = await mockRepo.getExpenses();

        expect(expenses.length, dummyExpenses.length);
        expect(expenses, containsAll(dummyExpenses));
      });

      test('should add new expense', () async {
        final newExpense = Expense(
          id: 'new_exp',
          amount: 50.00,
          date: DateTime.now(),
          categoryId: 'cat_food',
          createdAt: DateTime.now(),
        );

        await mockRepo.addExpense(newExpense);
        final expenses = await mockRepo.getExpenses();

        expect(expenses.length, dummyExpenses.length + 1);
        expect(expenses, contains(newExpense));
      });

      test('should update existing expense', () async {
        final originalExpense = dummyExpenses.first;
        final updatedExpense = originalExpense.copyWith(
          amount: 100.00,
          note: 'Updated note',
          updatedAt: DateTime.now(),
        );

        await mockRepo.updateExpense(updatedExpense);
        final expenses = await mockRepo.getExpenses();

        final foundExpense =
            expenses.firstWhere((e) => e.id == originalExpense.id);
        expect(foundExpense.amount, 100.00);
        expect(foundExpense.note, 'Updated note');
        expect(foundExpense.updatedAt, isNotNull);
      });

      test('should delete expense', () async {
        final expenseToDelete = dummyExpenses.first;

        await mockRepo.deleteExpense(expenseToDelete.id);
        final expenses = await mockRepo.getExpenses();

        expect(expenses.length, dummyExpenses.length - 1);
        expect(expenses, isNot(contains(expenseToDelete)));
      });
    });
  });

  group('Integration Tests', () {
    test('should maintain data consistency between categories and expenses',
        () async {
      final categoryRepo = MockCategoryRepo();
      final expenseRepo = MockExpenseRepo();

      // Get all data
      final categories = await categoryRepo.getCategories();
      final expenses = await expenseRepo.getExpenses();

      // Verify all expenses have valid category references
      for (final expense in expenses) {
        final categoryExists =
            categories.any((c) => c.id == expense.categoryId);
        expect(categoryExists, true,
            reason:
                'Expense ${expense.id} references non-existent category ${expense.categoryId}');
      }

      // Verify category-expense relationships
      for (final category in categories) {
        final categoryExpenses =
            expenses.where((e) => e.categoryId == category.id).toList();
        expect(categoryExpenses, isNotEmpty,
            reason: 'Category ${category.name} has no associated expenses');
      }
    });

    test('should handle category deletion with related expenses', () async {
      final categoryRepo = MockCategoryRepo();
      final expenseRepo = MockExpenseRepo();

      // Delete a category that has expenses
      final categoryToDelete = dummyCategories.first;
      await categoryRepo.deleteCategory(categoryToDelete.id);

      // Verify category is deleted
      final categories = await categoryRepo.getCategories();
      expect(categories, isNot(contains(categoryToDelete)));

      // Note: In a real database, you might want to handle related expenses
      // (either delete them or set categoryId to null)
      final expenses = await expenseRepo.getExpenses();
      final orphanedExpenses =
          expenses.where((e) => e.categoryId == categoryToDelete.id).toList();

      // In mock implementation, expenses remain (this is expected behavior)
      expect(orphanedExpenses, isNotEmpty);
    });
  });
}
