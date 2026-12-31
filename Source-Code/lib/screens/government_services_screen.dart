import 'package:material_ui/material_ui.dart';

class GovernmentServicesScreen extends StatelessWidget {
  const GovernmentServicesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const services = [
      (
        icon: Icons.badge_outlined,
        title: 'Leave & Attendance Planning',
        subtitle: 'Compute exact working days for official leave requests and approvals.',
      ),
      (
        icon: Icons.description_outlined,
        title: 'Application Deadlines',
        subtitle: 'Verify business-day submission windows for citizen applications and permits.',
      ),
      (
        icon: Icons.gavel_outlined,
        title: 'Notice & Compliance Periods',
        subtitle: 'Track statutory response timelines excluding weekends and public holidays.',
      ),
      (
        icon: Icons.event_note_outlined,
        title: 'Public Holiday Schedule',
        subtitle: 'Reference recognized national holidays used across government offices.',
      ),
    ];

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Text(
            'Government Services',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Official tools and timeline services provided through DAYORA.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          for (var i = 0; i < services.length; i++) ...[
            Card(
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: colors.primaryContainer,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(services[i].icon, color: colors.primary),
                ),
                title: Text(
                  services[i].title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Padding(
                  padding: const EdgeInsets.only(top: 4),
                  child: Text(services[i].subtitle),
                ),
              ),
            ),
            if (i < services.length - 1) const SizedBox(height: 12),
          ],
        ],
      ),
    );
  }
}
