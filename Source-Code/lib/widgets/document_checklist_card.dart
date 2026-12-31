import 'package:material_ui/material_ui.dart';

class DocumentChecklistCard extends StatefulWidget {
  const DocumentChecklistCard({super.key});

  @override
  State<DocumentChecklistCard> createState() => _DocumentChecklistCardState();
}

class _DocumentChecklistCardState extends State<DocumentChecklistCard> {
  static const Map<String, List<String>> _serviceDocuments = {
    'Passport Application & Renewal': [
      'Proof of Identity (National ID / Voter ID)',
      'Proof of Address (Utility Bill / Rental Agreement)',
      'Date of Birth Proof (Birth Certificate / School Record)',
      'Passport-size Photographs',
    ],
    'Birth & Death Certificate': [
      'Hospital or Municipal Registration Slip',
      'Applicant Government ID Proof',
      'Address Proof of Family / Applicant',
    ],
    'Income & Caste Certificate': [
      'Completed Application Form',
      'Family Income Statement / Salary Slip',
      'Permanent Address Proof',
      'Supporting Community / Family Record',
    ],
  };

  late String _selectedService;
  final Map<String, Set<String>> _checked = {};

  @override
  void initState() {
    super.initState();
    _selectedService = _serviceDocuments.keys.first;
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colors = theme.colorScheme;
    final docs = _serviceDocuments[_selectedService]!;
    final completed = _checked.putIfAbsent(_selectedService, () => <String>{});

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Required Documents Checklist',
          style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
        ),
        const SizedBox(height: 4),
        Text(
          'Select a service and mark each document as completed when ready.',
          style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        const SizedBox(height: 12),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                DropdownButtonFormField<String>(
                  initialValue: _selectedService,
                  items: [
                    for (final service in _serviceDocuments.keys)
                      DropdownMenuItem(value: service, child: Text(service)),
                  ],
                  onChanged: (value) {
                    if (value == null) return;
                    setState(() => _selectedService = value);
                  },
                  decoration: const InputDecoration(
                    labelText: 'Government Service',
                    prefixIcon: Icon(Icons.assignment_outlined),
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  '${completed.length} of ${docs.length} documents ready',
                  style: theme.textTheme.labelMedium?.copyWith(
                    color: colors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 6),
                for (final doc in docs)
                  CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    controlAffinity: ListTileControlAffinity.leading,
                    title: Text(
                      doc,
                      style: TextStyle(
                        decoration: completed.contains(doc)
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                      ),
                    ),
                    value: completed.contains(doc),
                    onChanged: (checked) {
                      setState(() {
                        if (checked == true) {
                          completed.add(doc);
                        } else {
                          completed.remove(doc);
                        }
                      });
                    },
                  ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
