import 'package:material_ui/material_ui.dart';

import '../models/calculation_record.dart';
import '../services/working_days_service.dart';
import '../widgets/date_input_field.dart';

class ComparisonScreen extends StatefulWidget {
  const ComparisonScreen({super.key});

  @override
  State<ComparisonScreen> createState() => _ComparisonScreenState();
}

class _ComparisonScreenState extends State<ComparisonScreen> {
  DateTime _startA = DateTime.now();
  DateTime _endA = DateTime.now().add(const Duration(days: 10));

  DateTime _startB = DateTime.now().add(const Duration(days: 14));
  DateTime _endB = DateTime.now().add(const Duration(days: 28));

  CalculationRecord? _resultA;
  CalculationRecord? _resultB;

  Future<void> _pickDate({required bool isRangeA, required bool isStart}) async {
    final initial = isRangeA
        ? (isStart ? _startA : _endA)
        : (isStart ? _startB : _endB);
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: DateTime(2000),
      lastDate: DateTime(2100),
    );
    if (picked == null) return;
    setState(() {
      if (isRangeA) {
        if (isStart) {
          _startA = picked;
        } else {
          _endA = picked;
        }
      } else {
        if (isStart) {
          _startB = picked;
        } else {
          _endB = picked;
        }
      }
    });
  }

  void _compare() {
    setState(() {
      _resultA = WorkingDaysService.calculate(
        startDate: _startA,
        endDate: _endA,
        includeStartDate: true,
        excludeWeekends: true,
        excludeHolidays: true,
      );
      _resultB = WorkingDaysService.calculate(
        startDate: _startB,
        endDate: _endB,
        includeStartDate: true,
        excludeWeekends: true,
        excludeHolidays: true,
      );
    });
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
            'Compare Date Ranges',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Compare working days between two date ranges side by side.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Range A', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 10),
                        DateInputField(
                          label: 'Start',
                          selectedDate: _startA,
                          icon: Icons.calendar_today_outlined,
                          onTap: () => _pickDate(isRangeA: true, isStart: true),
                        ),
                        const SizedBox(height: 10),
                        DateInputField(
                          label: 'End',
                          selectedDate: _endA,
                          icon: Icons.event_outlined,
                          onTap: () => _pickDate(isRangeA: true, isStart: false),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Card(
                  child: Padding(
                    padding: const EdgeInsets.all(14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('Range B', style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w800)),
                        const SizedBox(height: 10),
                        DateInputField(
                          label: 'Start',
                          selectedDate: _startB,
                          icon: Icons.calendar_today_outlined,
                          onTap: () => _pickDate(isRangeA: false, isStart: true),
                        ),
                        const SizedBox(height: 10),
                        DateInputField(
                          label: 'End',
                          selectedDate: _endB,
                          icon: Icons.event_outlined,
                          onTap: () => _pickDate(isRangeA: false, isStart: false),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          FilledButton.icon(
            onPressed: _compare,
            icon: const Icon(Icons.compare_arrows),
            label: const Text(
              'Compare Working Days',
              style: TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
            ),
          ),
          if (_resultA != null && _resultB != null) ...[
            const SizedBox(height: 22),
            Row(
              children: [
                Expanded(child: _CompareCard(title: 'Range A', record: _resultA!)),
                const SizedBox(width: 12),
                Expanded(child: _CompareCard(title: 'Range B', record: _resultB!)),
              ],
            ),
            const SizedBox(height: 12),
            _DifferenceBanner(a: _resultA!, b: _resultB!),
          ],
        ],
      ),
    );
  }
}

class _CompareCard extends StatelessWidget {
  const _CompareCard({required this.title, required this.record});

  final String title;
  final CalculationRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: theme.textTheme.labelLarge?.copyWith(
                color: colors.onSurfaceVariant,
                fontWeight: FontWeight.w700,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '${record.workingDays}',
              style: theme.textTheme.displaySmall?.copyWith(
                color: colors.primary,
                fontWeight: FontWeight.w800,
              ),
            ),
            const Text('Working Days'),
            const Divider(height: 20),
            Text('Total: ${record.totalDays}', style: theme.textTheme.bodySmall),
            Text('Weekends: ${record.weekendDays}', style: theme.textTheme.bodySmall),
            Text('Holidays: ${record.holidayDays}', style: theme.textTheme.bodySmall),
          ],
        ),
      ),
    );
  }
}

class _DifferenceBanner extends StatelessWidget {
  const _DifferenceBanner({required this.a, required this.b});

  final CalculationRecord a;
  final CalculationRecord b;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final diff = (a.workingDays - b.workingDays).abs();
    final message = diff == 0
        ? 'Both date ranges have the exact same number of working days (${a.workingDays}).'
        : a.workingDays > b.workingDays
            ? 'Range A has $diff more working ${diff == 1 ? 'day' : 'days'} than Range B.'
            : 'Range B has $diff more working ${diff == 1 ? 'day' : 'days'} than Range A.';

    return Card(
      color: colors.primary,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(Icons.analytics_outlined, color: colors.onPrimary),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                message,
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: colors.onPrimary,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
