import 'package:material_ui/material_ui.dart';

import 'models/calculation_record.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/login_screen.dart';
import 'theme/app_theme.dart';

class DayoraApp extends StatefulWidget {
  const DayoraApp({super.key});

  @override
  State<DayoraApp> createState() => _DayoraAppState();
}

class _DayoraAppState extends State<DayoraApp> {
  String? _signedInUser;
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

  void _handleSignOut() {
    setState(() {
      _signedInUser = null;
      _selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'DAYORA',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: ThemeMode.system,
      home: _signedInUser == null
          ? LoginScreen(
              onLoginSuccess: (user) => setState(() => _signedInUser = user),
            )
          : _ResponsiveShell(
              selectedIndex: _selectedIndex,
              onSelectIndex: (index) => setState(() => _selectedIndex = index),
              onSignOut: _handleSignOut,
              pages: [
                DashboardScreen(
                  onCalculate: () => setState(() => _selectedIndex = 1),
                  totalCalculations: _history.length,
                ),
                CalculatorScreen(onResultCalculated: _addRecord),
                HistoryScreen(records: _history, onClear: _clearHistory),
                const GuideScreen(),
              ],
            ),
    );
  }
}

class _ResponsiveShell extends StatelessWidget {
  const _ResponsiveShell({
    required this.selectedIndex,
    required this.onSelectIndex,
    required this.onSignOut,
    required this.pages,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelectIndex;
  final VoidCallback onSignOut;
  final List<Widget> pages;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 760;

        if (isDesktop) {
          return Scaffold(
            body: Row(
              children: [
                NavigationRail(
                  extended: constraints.maxWidth >= 1020,
                  selectedIndex: selectedIndex,
                  onDestinationSelected: onSelectIndex,
                  backgroundColor: colors.surface,
                  leading: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    child: Icon(Icons.account_balance, color: colors.primary, size: 28),
                  ),
                  trailing: Expanded(
                    child: Align(
                      alignment: Alignment.bottomCenter,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: IconButton(
                          onPressed: onSignOut,
                          icon: const Icon(Icons.logout_outlined),
                          tooltip: 'Sign Out',
                        ),
                      ),
                    ),
                  ),
                  destinations: const [
                    NavigationRailDestination(
                      icon: Icon(Icons.home_outlined),
                      selectedIcon: Icon(Icons.home),
                      label: Text('Home'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.date_range_outlined),
                      selectedIcon: Icon(Icons.date_range),
                      label: Text('Calculate'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.history_outlined),
                      selectedIcon: Icon(Icons.history),
                      label: Text('History'),
                    ),
                    NavigationRailDestination(
                      icon: Icon(Icons.menu_book_outlined),
                      selectedIcon: Icon(Icons.menu_book),
                      label: Text('Guide'),
                    ),
                  ],
                ),
                VerticalDivider(width: 1, color: colors.outlineVariant),
                Expanded(
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 900),
                      child: IndexedStack(index: selectedIndex, children: pages),
                    ),
                  ),
                ),
              ],
            ),
          );
        }

        return Scaffold(
          appBar: AppBar(
            title: const Text(
              'DAYORA',
              style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.4),
            ),
            actions: [
              IconButton(
                onPressed: onSignOut,
                icon: const Icon(Icons.logout_outlined),
                tooltip: 'Sign Out',
              ),
            ],
          ),
          body: IndexedStack(index: selectedIndex, children: pages),
          bottomNavigationBar: NavigationBar(
            selectedIndex: selectedIndex,
            onDestinationSelected: onSelectIndex,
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
        );
      },
    );
  }
}
