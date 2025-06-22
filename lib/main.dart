import 'package:expense_tracking/ui/screen/dashboard/dashboard_screen.dart';
import 'package:expense_tracking/widgets/appbar/my_appbar.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(App());
}

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bunny Search Searchbar Demo',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        appBar: MyAppbar(
          title: "Expense",
        ),
        floatingActionButton: FloatingActionButton(
          onPressed: () {},
          shape: CircleBorder(),
          backgroundColor: Colors.blue,
          hoverColor: Colors.lightBlueAccent,
          elevation: 10,
          child: Center(
              child: Icon(
            Icons.add,
            color: Colors.white,
          )),
        ),
        body: DashboardScreen(),
      ),
    );
  }
}
