import 'package:material_ui/material_ui.dart';

import '../models/calculation_record.dart';
import '../services/working_days_service.dart';
import '../utils/dayora_notifications.dart';
import '../widgets/result_summary_section.dart';

class HistoryScreen extends StatelessWidget {
  const HistoryScreen({
    super.key,
    required this.records,
    required this.onDeleteRecord,
    required this.onClear,
  });

  final List<CalculationRecord> records;
  final ValueChanged<int> onDeleteRecord;
  final VoidCallback onClear;

  void _viewDetails(BuildContext context, CalculationRecord record) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        contentPadding: const EdgeInsets.fromLTRB(20, 20, 20, 8),
        content: SingleChildScrollView(
          child: SizedBox(
            width: 420,
            child: ResultSummarySection(record: record),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 20, 12, 12),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Calculation History',
                        style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
                      ),
                      Text(
                        'View or delete your previous working day calculations.',
                        style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ],
                  ),
                ),
                if (records.isNotEmpty)
                  TextButton.icon(
                    onPressed: () {
                      onClear();
                      DayoraNotifications.showInfo(context, 'All calculation records cleared.');
                    },
                    icon: const Icon(Icons.delete_sweep_outlined),
                    label: const Text('Clear All'),
                  ),
              ],
            ),
          ),
          Expanded(
            child: records.isEmpty
                ? Center(
                    child: Padding(
                      padding: const EdgeInsets.all(32),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.history, size: 56, color: colors.outline),
                          const SizedBox(height: 12),
                          Text(
                            'No calculations yet',
                            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            'Use the Working Day Calculator to compute working days. Your records will appear here.',
                            textAlign: TextAlign.center,
                            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
                          ),
                        ],
                      ),
                    ),
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
                    itemCount: records.length,
                    separatorBuilder: (context, index) => const SizedBox(height: 10),
                    itemBuilder: (context, index) {
                      final record = records[index];
                      return Card(
                        child: ListTile(
                          onTap: () => _viewDetails(context, record),
                          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                          leading: CircleAvatar(
                            backgroundColor: colors.primaryContainer,
                            child: Text(
                              '${record.workingDays}',
                              style: TextStyle(
                                color: colors.primary,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                          title: Text(
                            '${WorkingDaysService.formatDate(record.startDate)} – ${WorkingDaysService.formatDate(record.endDate)}',
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          subtitle: Text(
                            'Total: ${record.totalDays} • Weekends: ${record.weekendDays} • Holidays: ${record.holidayDays}',
                          ),
                          trailing: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              IconButton(
                                icon: const Icon(Icons.visibility_outlined),
                                tooltip: 'View details',
                                onPressed: () => _viewDetails(context, record),
                              ),
                              IconButton(
                                icon: const Icon(Icons.delete_outline),
                                tooltip: 'Delete record',
                                onPressed: () {
                                  onDeleteRecord(index);
                                  DayoraNotifications.showInfo(context, 'Calculation record deleted.');
                                },
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
