import 'package:material_ui/material_ui.dart';

import 'models/calculation_record.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'theme/app_theme.dart';

class DayoraApp extends StatefulWidget {
  const DayoraApp({super.key});

  @override
  State<DayoraApp> createState() => _DayoraAppState();
}

class _DayoraAppState extends State<DayoraApp> {
  int _selectedIndex = 0;
  final List<CalculationRecord> _history = [];

  void _addRecord(CalculationRecord record) {
    setState(() {
      _history.insert(0, record);
    });
  }

  void _clearHistory() {
    setState(() {
      _history.clear();
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(
        onCalculate: () => setState(() => _selectedIndex = 1),
        totalCalculations: _history.length,
      ),
      CalculatorScreen(onResultCalculated: _addRecord),
      HistoryScreen(records: _history, onClear: _clearHistory),
      const GuideScreen(),
    ];

    return MaterialApp(
      title: 'DAYORA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: Scaffold(
        body: IndexedStack(index: _selectedIndex, children: destinations),
        bottomNavigationBar: NavigationBar(
          selectedIndex: _selectedIndex,
          onDestinationSelected: (index) => setState(() => _selectedIndex = index),
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.date_range_outlined),
              selectedIcon: Icon(Icons.date_range),
              label: 'Calculate',
            ),
            NavigationDestination(
              icon: Icon(Icons.history_outlined),
              selectedIcon: Icon(Icons.history),
              label: 'History',
            ),
            NavigationDestination(
              icon: Icon(Icons.menu_book_outlined),
              selectedIcon: Icon(Icons.menu_book),
              label: 'Guide',
            ),
          ],
        ),
      ),
    );
  }
}
