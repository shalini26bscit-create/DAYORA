import 'package:material_ui/material_ui.dart';

class ApplicationProcedureCard extends StatelessWidget {
  const ApplicationProcedureCard({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    const steps = [
      (
        title: 'Choose Your Service',
        instruction: 'Pick the government service you need and read its basic eligibility rules.',
      ),
      (
        title: 'Prepare Required Documents',
        instruction: 'Use the checklist to gather valid ID, address proof, and supporting records.',
      ),
      (
        title: 'Submit the Application Form',
        instruction: 'Fill in accurate personal details online or at your nearest citizen service center.',
      ),
      (
        title: 'Official Verification',
        instruction: 'Wait for the concerned office to verify your submitted documents.',
      ),
      (
        title: 'Track Working Days & Receive Approval',
        instruction: 'Use DAYORA to estimate the expected completion date in official working days.',
      ),
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Step-by-Step Application Procedure',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Follow these five simple steps in order to apply smoothly.',
          style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                for (var i = 0; i < steps.length; i++) ...[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 16,
                        backgroundColor: colors.primary,
                        child: Text(
                          '${i + 1}',
                          style: TextStyle(
                            color: colors.onPrimary,
                            fontSize: 13,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              steps[i].title,
                              style: theme.textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            const SizedBox(height: 2),
                            Text(
                              steps[i].instruction,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (i < steps.length - 1) const Divider(height: 22),
                ],
              ],
            ),
          ),
        ),
      ],
    );
  }
}
