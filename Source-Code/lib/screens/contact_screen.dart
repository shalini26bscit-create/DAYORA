import 'package:material_ui/material_ui.dart';

class ContactScreen extends StatelessWidget {
  const ContactScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Text(
            'Contact Us',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Reach the DAYORA support desk for assistance.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Card(
            child: Column(
              children: [
                ListTile(
                  leading: Icon(Icons.email_outlined, color: colors.primary),
                  title: const Text('Email Support', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: const Text('support@dayora.gov'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.phone_outlined, color: colors.primary),
                  title: const Text('Helpline', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: const Text('1800-000-2026 (Mon–Fri, 9:00 AM – 5:30 PM)'),
                ),
                const Divider(height: 1),
                ListTile(
                  leading: Icon(Icons.location_on_outlined, color: colors.primary),
                  title: const Text('Office Address', style: TextStyle(fontWeight: FontWeight.w700)),
                  subtitle: const Text('Citizen Services Division, Government Secretariat'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
