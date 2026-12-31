import 'package:material_ui/material_ui.dart';

import '../models/calculation_record.dart';
import '../services/working_days_service.dart';

class CalculatorScreen extends StatefulWidget {
  const CalculatorScreen({
    super.key,
    required this.onResultCalculated,
  });

  final ValueChanged<CalculationRecord> onResultCalculated;

  @override
  State<CalculatorScreen> createState() => _CalculatorScreenState();
}

class _CalculatorScreenState extends State<CalculatorScreen> {
  DateTime _startDate = DateTime.now();
  DateTime _endDate = DateTime.now().add(const Duration(days: 14));
  bool _includeStartDate = true;
  bool _excludeWeekends = true;
  bool _excludeHolidays = true;
  CalculationRecord? _result;

  Future<void> _pickDate({required bool isStart}) async {
    final initial = isStart ? _startDate : _endDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
      helpText: isStart ? 'Select start date' : 'Select end date',
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
      } else {
        _endDate = picked;
      }
    });
  }

  void _swapDates() {
    setState(() {
      final temp = _startDate;
      _startDate = _endDate;
      _endDate = temp;
    });
  }

  void _calculate() {
    final record = WorkingDaysService.calculate(
      startDate: _startDate,
      endDate: _endDate,
      includeStartDate: _includeStartDate,
      excludeWeekends: _excludeWeekends,
      excludeHolidays: _excludeHolidays,
    );
    setState(() => _result = record);
    widget.onResultCalculated(record);
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
        children: [
          Text(
            'Working Days Calculator',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Select two dates to calculate official business days.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  _DateField(
                    label: 'Start Date',
                    value: WorkingDaysService.formatDate(_startDate),
                    icon: Icons.calendar_today_outlined,
                    onTap: () => _pickDate(isStart: true),
                  ),
                  const SizedBox(height: 8),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: _swapDates,
                      icon: const Icon(Icons.swap_vert, size: 18),
                      label: const Text('Swap dates'),
                    ),
                  ),
                  const SizedBox(height: 4),
                  _DateField(
                    label: 'End Date',
                    value: WorkingDaysService.formatDate(_endDate),
                    icon: Icons.event_outlined,
                    onTap: () => _pickDate(isStart: false),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Include start date'),
                  subtitle: const Text('Count the start date inside the range'),
                  value: _includeStartDate,
                  onChanged: (value) => setState(() => _includeStartDate = value),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Exclude weekends'),
                  subtitle: const Text('Skip Saturdays and Sundays'),
                  value: _excludeWeekends,
                  onChanged: (value) => setState(() => _excludeWeekends = value),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Exclude public holidays'),
                  subtitle: const Text('Skip standard government holidays'),
                  value: _excludeHolidays,
                  onChanged: (value) => setState(() => _excludeHolidays = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          FilledButton.icon(
            onPressed: _calculate,
            style: FilledButton.styleFrom(
              padding: const EdgeInsets.symmetric(vertical: 16),
            ),
            icon: const Icon(Icons.calculate),
            label: const Text(
              'Calculate Working Days',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
            ),
          ),
          if (_result != null) ...[
            const SizedBox(height: 24),
            _ResultCard(record: _result!),
          ],
        ],
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        decoration: BoxDecoration(
          border: Border.all(color: colors.outlineVariant),
          borderRadius: BorderRadius.circular(14),
        ),
        child: Row(
          children: [
            Icon(icon, color: colors.primary),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.labelMedium?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            Icon(Icons.edit_calendar_outlined, color: colors.onSurfaceVariant, size: 20),
          ],
        ),
      ),
    );
  }
}

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.record});

  final CalculationRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.primaryContainer.withValues(alpha: 0.55),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'RESULT SUMMARY',
              style: theme.textTheme.labelMedium?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.8,
              ),
            ),
            const SizedBox(height: 8),
            Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Text(
                  '${record.workingDays}',
                  style: theme.textTheme.displayMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w800,
                    height: 1,
                  ),
                ),
                const SizedBox(width: 10),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    record.workingDays == 1 ? 'Working Day' : 'Working Days',
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(
              '${WorkingDaysService.formatDate(record.startDate)} – ${WorkingDaysService.formatDate(record.endDate)}',
              style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
            ),
            const Divider(height: 28),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _BreakdownItem(label: 'Total Days', value: '${record.totalDays}'),
                _BreakdownItem(label: 'Weekends', value: '${record.weekendDays}'),
                _BreakdownItem(label: 'Holidays', value: '${record.holidayDays}'),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _BreakdownItem extends StatelessWidget {
  const _BreakdownItem({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 2),
        Text(
          value,
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
        ),
      ],
    );
  }
}
