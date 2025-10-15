import 'package:expense_tracking/data/local/local_category_repository.dart';
import 'package:expense_tracking/data/local/local_expense_repository.dart';
import 'package:expense_tracking/data/local/local_income_repository.dart';
import 'package:expense_tracking/data/mock_repo/mock_category_repo.dart';
import 'package:expense_tracking/data/mock_repo/mock_expense_repo.dart';
import 'package:expense_tracking/data/mock_repo/mock_income_repo.dart';
import 'package:expense_tracking/ui/provider/category_provider.dart';
import 'package:expense_tracking/ui/provider/expense_provider.dart';
import 'package:expense_tracking/ui/provider/income_provider.dart';
import 'package:expense_tracking/ui/screen/category/category_screen.dart';
import 'package:expense_tracking/ui/screen/dashboard/dashboard_screen.dart';
import 'package:expense_tracking/ui/screen/dashboard/dashboard_v2.dart';
import 'package:expense_tracking/ui/screen/expense/expense_screen.dart';
import 'package:expense_tracking/ui/screen/expense/form/expense_form_modal.dart';
import 'package:expense_tracking/ui/screen/income/income_screen.dart';
import 'package:expense_tracking/ui/theme/app_theme.dart';
import 'package:expense_tracking/widgets/appbar/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      ChangeNotifierProvider(
        create: (_) => CategoryProvider(repository: LocalCategoryRepository()),
      ),
      ChangeNotifierProvider(
        create: (_) => ExpenseProvider(repository: LocalExpenseRepository()),
      ),
      ChangeNotifierProvider(
        create: (_) => IncomeProvider(repository: LocalIncomeRepository()),
      ),
      // ChangeNotifierProvider(
      //   create: (_) => CategoryProvider(repository: MockCategoryRepo()),
      // ),
      // ChangeNotifierProvider(
      //   create: (_) => ExpenseProvider(repository: MockExpenseRepo()),
      // ),
      // ChangeNotifierProvider(
      //   create: (_) => IncomeProvider(repository: MockIncomeRepo()),
      // ),
    ],
    child: App(),
  ));
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    final appTheme = AppTheme();

    return MaterialApp(
      title: 'Xpend',
      theme: ThemeData(
        scaffoldBackgroundColor: appTheme.backgroundColor,
        cardColor: appTheme.surfaceColor,
        primaryColor: appTheme.primaryColor,
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            fontSize: appTheme.fontSizeM,
            color: appTheme.textPrimary,
          ),
        ),
        appBarTheme: AppBarTheme(
          backgroundColor: appTheme.primaryColor,
          foregroundColor: appTheme.textOnPrimary,
          elevation: appTheme.elevationLow,
          titleTextStyle: TextStyle(
            fontSize: appTheme.fontSizeXL,
            fontWeight: appTheme.fontWeightBold,
            color: appTheme.textOnPrimary,
          ),
        ),
      ),
      debugShowCheckedModeBanner: false,
      home: MainNavigationScreen(appTheme: AppTheme()),
    );
  }
}

class MainNavigationScreen extends StatefulWidget {
  final AppTheme appTheme;
  const MainNavigationScreen({super.key, required this.appTheme});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    ModernDashboardScreen(),
    CategoryScreen(),
    ExpenseScreen(),
    IncomeScreen(),
  ];

  void _onTabTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      // floatingActionButton: Container(
      //   width: 64,
      //   height: 64,
      //   decoration: BoxDecoration(
      //     gradient: LinearGradient(
      //       colors: [Colors.purple[400]!, Colors.purple[600]!],
      //     ),
      //     shape: BoxShape.circle,
      //     boxShadow: [
      //       BoxShadow(
      //         color: Colors.purple.shade300,
      //         blurRadius: 20,
      //         offset: const Offset(0, 10),
      //       ),
      //     ],
      //   ),
      //   child: IconButton(
      //     icon: const Icon(Icons.add, color: Colors.white, size: 32),
      //     onPressed: () async {
      //       await showModalBottomSheet<bool>(
      //         context: context,
      //         isScrollControlled: true,
      //         builder: (_) => const ExpenseFormModal(),
      //       );
      //     },
      //   ),
      // ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: BottomAppBar(
        color: Colors.white,
        elevation: 8,
        notchMargin: 8,
        shape: const CircularNotchedRectangle(),
        child: SizedBox(
          height: 60,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              IconButton(
                icon: Icon(
                  Icons.home,
                  color: _selectedIndex == 0
                      ? Colors.purple[600]
                      : Colors.grey[400],
                ),
                onPressed: () => _onTabTapped(0),
              ),
              IconButton(
                icon: Icon(
                  Icons.bar_chart,
                  color: _selectedIndex == 1
                      ? Colors.purple[600]
                      : Colors.grey[400],
                ),
                onPressed: () => _onTabTapped(1),
              ),
              // const SizedBox(width: 64), // Space for FAB
              IconButton(
                icon: Icon(
                  Icons.track_changes,
                  color: _selectedIndex == 2
                      ? Colors.purple[600]
                      : Colors.grey[400],
                ),
                onPressed: () => _onTabTapped(2),
              ),
              IconButton(
                icon: Icon(
                  Icons.attach_money,
                  color: _selectedIndex == 3
                      ? Colors.purple[600]
                      : Colors.grey[400],
                ),
                onPressed: () => _onTabTapped(3),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
