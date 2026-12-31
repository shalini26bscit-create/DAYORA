import 'package:material_ui/material_ui.dart';

class DayoraNavItem {
  const DayoraNavItem({
    required this.label,
    required this.icon,
    required this.selectedIcon,
    required this.description,
  });

  final String label;
  final IconData icon;
  final IconData selectedIcon;
  final String description;
}

const List<DayoraNavItem> dayoraNavItems = [
  DayoraNavItem(
    label: 'Home',
    icon: Icons.home_outlined,
    selectedIcon: Icons.home,
    description: 'Overview & quick start',
  ),
  DayoraNavItem(
    label: 'Working Day Calculator',
    icon: Icons.date_range_outlined,
    selectedIcon: Icons.date_range,
    description: 'Count working days',
  ),
  DayoraNavItem(
    label: 'Compare',
    icon: Icons.compare_arrows_outlined,
    selectedIcon: Icons.compare_arrows,
    description: 'Compare date ranges',
  ),
  DayoraNavItem(
    label: 'Calendar',
    icon: Icons.calendar_month_outlined,
    selectedIcon: Icons.calendar_month,
    description: 'Monthly holiday view',
  ),
  DayoraNavItem(
    label: 'History',
    icon: Icons.history_outlined,
    selectedIcon: Icons.history,
    description: 'Previous calculations',
  ),
  DayoraNavItem(
    label: 'Government Service',
    icon: Icons.account_balance_outlined,
    selectedIcon: Icons.account_balance,
    description: 'Official citizen services',
  ),
  DayoraNavItem(
    label: 'About Us',
    icon: Icons.info_outline,
    selectedIcon: Icons.info,
    description: 'About DAYORA portal',
  ),
  DayoraNavItem(
    label: 'Contact Us',
    icon: Icons.contact_support_outlined,
    selectedIcon: Icons.contact_support,
    description: 'Support & helpline',
  ),
];

class DayoraDrawer extends StatelessWidget {
  const DayoraDrawer({
    super.key,
    required this.selectedIndex,
    required this.userName,
    required this.onSelectIndex,
    required this.onSignOut,
  });

  final int selectedIndex;
  final String userName;
  final ValueChanged<int> onSelectIndex;
  final VoidCallback onSignOut;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Drawer(
      backgroundColor: colors.surface,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
              color: colors.primary,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Icon(Icons.account_balance, color: Colors.white, size: 32),
                  const SizedBox(height: 12),
                  const Text(
                    'DAYORA',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.5,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'Signed in as $userName',
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.8),
                      fontSize: 13,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Expanded(
              child: ListView.builder(
                itemCount: dayoraNavItems.length,
                itemBuilder: (context, index) {
                  final item = dayoraNavItems[index];
                  final isSelected = index == selectedIndex;
                  return ListTile(
                    selected: isSelected,
                    selectedTileColor: colors.primaryContainer,
                    leading: Icon(
                      isSelected ? item.selectedIcon : item.icon,
                      color: isSelected ? colors.primary : colors.onSurfaceVariant,
                    ),
                    title: Text(
                      item.label,
                      style: TextStyle(
                        fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
                      ),
                    ),
                    subtitle: Text(
                      item.description,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      onSelectIndex(index);
                    },
                  );
                },
              ),
            ),
            const Divider(height: 1),
            ListTile(
              leading: const Icon(Icons.logout_outlined),
              title: const Text('Sign Out'),
              onTap: () {
                Navigator.of(context).pop();
                onSignOut();
              },
            ),
          ],
        ),
      ),
    );
  }
}
