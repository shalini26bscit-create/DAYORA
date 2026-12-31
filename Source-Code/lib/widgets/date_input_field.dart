import 'package:material_ui/material_ui.dart';

import '../services/working_days_service.dart';

class DateInputField extends StatelessWidget {
  const DateInputField({
    super.key,
    required this.label,
    required this.selectedDate,
    required this.icon,
    required this.onTap,
    this.helperText,
  });

  final String label;
  final DateTime selectedDate;
  final IconData icon;
  final VoidCallback onTap;
  final String? helperText;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 6),
        InkWell(
          onTap: onTap,
          borderRadius: BorderRadius.circular(12),
          child: InputDecorator(
            decoration: InputDecoration(
              prefixIcon: Icon(icon, color: colors.primary),
              suffixIcon: Icon(
                Icons.edit_calendar_outlined,
                color: colors.onSurfaceVariant,
                size: 20,
              ),
              helperText: helperText,
            ),
            child: Text(
              WorkingDaysService.formatDate(selectedDate),
              style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
            ),
          ),
        ),
      ],
    );
  }
}
