import 'package:material_ui/material_ui.dart';

class EligibilityChecklistCard extends StatelessWidget {
  const EligibilityChecklistCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const requirements = [
      (
        icon: Icons.verified_user_outlined,
        title: 'Age & Citizenship',
        detail: 'Check that you meet the minimum age and citizenship or residency rules for the service.',
      ),
      (
        icon: Icons.badge_outlined,
        title: 'Valid Identity Proof',
        detail: 'Keep a government-issued ID card ready (such as a national ID, passport, or voter ID).',
      ),
      (
        icon: Icons.home_outlined,
        title: 'Address Proof',
        detail: 'Have a recent utility bill, rental agreement, or official record showing your current address.',
      ),
      (
        icon: Icons.folder_outlined,
        title: 'Supporting Documents',
        detail: 'Gather any income, birth, education, or family certificates requested in the form.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Basic Eligibility Checklist',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Review these simple requirements before applying for a government service.',
          style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        Card(
          child: Column(
            children: [
              for (var i = 0; i < requirements.length; i++) ...[
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                  leading: Icon(requirements[i].icon, color: colors.primary),
                  title: Text(
                    requirements[i].title,
                    style: const TextStyle(fontWeight: FontWeight.w700),
                  ),
                  subtitle: Text(requirements[i].detail),
                ),
                if (i < requirements.length - 1) const Divider(height: 1),
              ],
            ],
          ),
        ),
      ],
    );
  }
}
