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
import 'package:expense_tracking/ui/screen/income/income_screen.dart';
import 'package:expense_tracking/ui/theme/app_theme.dart';
import 'package:expense_tracking/widgets/appbar/my_appbar.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(MultiProvider(
    providers: [
      // ChangeNotifierProvider(
      //   create: (_) => CategoryProvider(repository: LocalCategoryRepository()),
      // ),
      // ChangeNotifierProvider(
      //   create: (_) => ExpenseProvider(repository: LocalExpenseRepository()),
      // ),
      // ChangeNotifierProvider(
      //   create: (_) => IncomeProvider(repository: LocalIncomeRepository()),
      // ),
      ChangeNotifierProvider(
        create: (_) => CategoryProvider(repository: MockCategoryRepo()),
      ),
      ChangeNotifierProvider(
        create: (_) => ExpenseProvider(repository: MockExpenseRepo()),
      ),
      ChangeNotifierProvider(
        create: (_) => IncomeProvider(repository: MockIncomeRepo()),
      ),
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

  final List<BottomNavigationBarItem> _navItems = const [
    BottomNavigationBarItem(
      icon: Icon(Icons.dashboard),
      label: "Dashboard",
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.category),
      label: "Categories",
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.money),
      label: "Expenses",
    ),
    BottomNavigationBarItem(
      icon: Icon(Icons.attach_money_outlined),
      label: "Income",
    ),
    // BottomNavigationBarItem(
    //   icon: Icon(Icons.savings),
    //   label: "Saving",
    // ),
  ];

  void _onTabTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final appTheme = widget.appTheme;

    return Scaffold(
      // appBar: const MyAppbar(title: "Xpend"),
      body: IndexedStack(
        index: _selectedIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onTabTapped,
        items: _navItems,
        selectedItemColor: appTheme.lightColor,
        unselectedItemColor: Colors.grey[600],
        type: BottomNavigationBarType.fixed,
        backgroundColor: appTheme.surfaceColor,
      ),
    );
  }
}
