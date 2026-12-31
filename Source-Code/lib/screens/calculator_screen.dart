import 'package:material_ui/material_ui.dart';

import '../models/calculation_record.dart';
import '../services/working_days_service.dart';
import '../utils/date_validator.dart';
import '../widgets/date_input_field.dart';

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
  Set<int> _weekendDays = {DateTime.saturday, DateTime.sunday};
  String? _errorMessage;
  CalculationRecord? _result;

  Future<void> _pickDate({required bool isStart}) async {
    final initial = isStart ? _startDate : _endDate;
    final picked = await showDatePicker(
      context: context,
      initialDate: initial,
      firstDate: isStart ? DateTime(2000) : _startDate,
      lastDate: DateTime(2100),
      helpText: isStart ? 'Select starting date' : 'Select ending date',
    );
    if (picked == null) return;
    setState(() {
      if (isStart) {
        _startDate = picked;
      } else {
        _endDate = picked;
      }
      _errorMessage = DateValidator.validateRange(
        startDate: _startDate,
        endDate: _endDate,
      );
    });
  }

  void _swapDates() {
    setState(() {
      final temp = _startDate;
      _startDate = _endDate;
      _endDate = temp;
    });
  }

  void _reset() {
    setState(() {
      _startDate = DateTime.now();
      _endDate = DateTime.now().add(const Duration(days: 14));
      _includeStartDate = true;
      _excludeWeekends = true;
      _excludeHolidays = true;
      _weekendDays = {DateTime.saturday, DateTime.sunday};
      _errorMessage = null;
      _result = null;
    });
  }

  void _calculate() {
    final error = DateValidator.validateRange(
      startDate: _startDate,
      endDate: _endDate,
    );
    if (error != null) {
      setState(() {
        _errorMessage = error;
        _result = null;
      });
      return;
    }
    final record = WorkingDaysService.calculate(
      startDate: _startDate,
      endDate: _endDate,
      includeStartDate: _includeStartDate,
      excludeWeekends: _excludeWeekends,
      excludeHolidays: _excludeHolidays,
      customWeekendDays: _weekendDays,
    );
    setState(() {
      _errorMessage = null;
      _result = record;
    });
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
            'Working Day Calculator',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Enter a starting date and ending date to calculate total working days.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  DateInputField(
                    label: 'Starting Date',
                    selectedDate: _startDate,
                    icon: Icons.calendar_today_outlined,
                    helperText: 'Tap to choose the first date',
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
                  DateInputField(
                    label: 'Ending Date',
                    selectedDate: _endDate,
                    icon: Icons.event_outlined,
                    helperText: 'Must be on or after the starting date',
                    onTap: () => _pickDate(isStart: false),
                  ),
                ],
              ),
            ),
          ),
          if (_errorMessage != null) ...[
            const SizedBox(height: 12),
            Card(
              color: colors.errorContainer,
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Row(
                  children: [
                    Icon(Icons.error_outline, color: colors.error),
                    const SizedBox(width: 10),
                    Expanded(
                      child: Text(
                        _errorMessage!,
                        style: TextStyle(color: colors.onErrorContainer, fontWeight: FontWeight.w600),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                SwitchListTile(
                  title: const Text('Include starting date'),
                  subtitle: const Text('Count the starting date inside the range'),
                  value: _includeStartDate,
                  onChanged: (value) => setState(() => _includeStartDate = value),
                ),
                const Divider(height: 1),
                SwitchListTile(
                  title: const Text('Exclude weekends'),
                  subtitle: const Text('Choose which days count as weekends below'),
                  value: _excludeWeekends,
                  onChanged: (value) => setState(() => _excludeWeekends = value),
                ),
                if (_excludeWeekends)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                    child: Wrap(
                      spacing: 8,
                      runSpacing: 6,
                      children: [
                        for (final entry in const [
                          (DateTime.monday, 'Mon'),
                          (DateTime.tuesday, 'Tue'),
                          (DateTime.wednesday, 'Wed'),
                          (DateTime.thursday, 'Thu'),
                          (DateTime.friday, 'Fri'),
                          (DateTime.saturday, 'Sat'),
                          (DateTime.sunday, 'Sun'),
                        ])
                          FilterChip(
                            label: Text(entry.$2),
                            selected: _weekendDays.contains(entry.$1),
                            onSelected: (selected) {
                              setState(() {
                                final updated = Set<int>.from(_weekendDays);
                                if (selected) {
                                  updated.add(entry.$1);
                                } else {
                                  updated.remove(entry.$1);
                                }
                                _weekendDays = updated;
                              });
                            },
                          ),
                      ],
                    ),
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
          Row(
            children: [
              Expanded(
                flex: 3,
                child: FilledButton.icon(
                  onPressed: _calculate,
                  icon: const Icon(Icons.calculate),
                  label: const Text(
                    'Calculate',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: OutlinedButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
              ),
            ],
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

class _ResultCard extends StatelessWidget {
  const _ResultCard({required this.record});

  final CalculationRecord record;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return Card(
      color: colors.primaryContainer,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'TOTAL WORKING DAYS',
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
                _BreakdownItem(label: 'Excluded', value: '${record.totalExcludedDays}'),
              ],
            ),
            if (record.excludedHolidayDetails.isNotEmpty) ...[
              const Divider(height: 24),
              Text(
                'Excluded Holidays',
                style: theme.textTheme.labelMedium?.copyWith(fontWeight: FontWeight.w700),
              ),
              const SizedBox(height: 6),
              for (final detail in record.excludedHolidayDetails)
                Padding(
                  padding: const EdgeInsets.only(bottom: 2),
                  child: Text(
                    '• $detail',
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                ),
            ],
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
