import 'package:material_ui/material_ui.dart';

import '../services/working_days_service.dart';

class GuideScreen extends StatelessWidget {
  const GuideScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final holidays = WorkingDaysService.defaultHolidays.entries.toList();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Text(
            'User Guide',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Understand how DAYORA counts official working days.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          const _GuideCard(
            icon: Icons.help_outline,
            title: 'What is a working day?',
            body: 'A working day is typically Monday through Friday, excluding Saturdays, Sundays, and recognized public holidays.',
          ),
          const SizedBox(height: 12),
          const _GuideCard(
            icon: Icons.toggle_on_outlined,
            title: 'Include start date option',
            body: 'Turn this on when the first day counts toward the deadline. Turn it off to count only the days after your start date.',
          ),
          const SizedBox(height: 22),
          Text(
            'Included Public Holidays',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < holidays.length; i++) ...[
                  ListTile(
                    leading: Icon(Icons.flag_outlined, color: colors.primary),
                    title: Text(
                      holidays[i].value,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    trailing: Text(
                      holidays[i].key,
                      style: theme.textTheme.labelLarge?.copyWith(color: colors.onSurfaceVariant),
                    ),
                  ),
                  if (i < holidays.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _GuideCard extends StatelessWidget {
  const _GuideCard({
    required this.icon,
    required this.title,
    required this.body,
  });

  final IconData icon;
  final String title;
  final String body;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: colors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    body,
                    style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
