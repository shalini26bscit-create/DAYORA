import 'package:material_ui/material_ui.dart';

import '../models/government_service.dart';
import '../models/holiday_entry.dart';
import '../widgets/application_procedure_card.dart';
import '../widgets/document_checklist_card.dart';
import '../widgets/eligibility_checklist_card.dart';
import '../widgets/service_search_bar.dart';

class GovernmentServicesScreen extends StatefulWidget {
  const GovernmentServicesScreen({super.key});

  @override
  State<GovernmentServicesScreen> createState() => _GovernmentServicesScreenState();
}

class _GovernmentServicesScreenState extends State<GovernmentServicesScreen> {
  String _selectedRegion = RegionalHolidays.byRegion.keys.first;
  String _selectedCategory = 'All';
  String _selectedType = 'All';
  String _searchQuery = '';
  final TextEditingController _searchController = TextEditingController();
  late List<HolidayEntry> _holidays;

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _holidays = List<HolidayEntry>.from(RegionalHolidays.byRegion[_selectedRegion]!);
  }

  void _changeRegion(String? region) {
    if (region == null) return;
    setState(() {
      _selectedRegion = region;
      _holidays = List<HolidayEntry>.from(RegionalHolidays.byRegion[region]!);
    });
  }

  Future<void> _showAddHolidayDialog() async {
    final nameController = TextEditingController();
    final dateController = TextEditingController();
    final added = await showDialog<HolidayEntry>(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Add Public Holiday'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Holiday Name',
                  hintText: 'e.g. Regional Festival',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: dateController,
                decoration: const InputDecoration(
                  labelText: 'Date (MM-DD)',
                  hintText: 'e.g. 04-15',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            FilledButton(
              onPressed: () {
                final name = nameController.text.trim();
                final date = dateController.text.trim();
                if (name.isEmpty || !RegExp(r'^\d{2}-\d{2}$').hasMatch(date)) return;
                Navigator.of(context).pop(HolidayEntry(monthDay: date, name: name));
              },
              child: const Text('Add'),
            ),
          ],
        );
      },
    );
    nameController.dispose();
    dateController.dispose();
    if (added == null) return;
    setState(() {
      _holidays.add(added);
      _holidays.sort((a, b) => a.monthDay.compareTo(b.monthDay));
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
            'Government Services',
            style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w800),
          ),
          const SizedBox(height: 4),
          Text(
            'Manage regional public holidays used in DAYORA calculations.',
            style: theme.textTheme.bodyMedium?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 20),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Select Region',
                    style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 8),
                  DropdownButtonFormField<String>(
                    initialValue: _selectedRegion,
                    items: [
                      for (final region in RegionalHolidays.byRegion.keys)
                        DropdownMenuItem(value: region, child: Text(region)),
                    ],
                    onChanged: _changeRegion,
                    decoration: const InputDecoration(
                      prefixIcon: Icon(Icons.public_outlined),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Public Holidays (${_holidays.length})',
                  style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              FilledButton.tonalIcon(
                onPressed: _showAddHolidayDialog,
                icon: const Icon(Icons.add, size: 18),
                label: const Text('Add Holiday'),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Card(
            child: Column(
              children: [
                for (var i = 0; i < _holidays.length; i++) ...[
                  ListTile(
                    leading: Icon(Icons.event_outlined, color: colors.primary),
                    title: Text(
                      _holidays[i].name,
                      style: const TextStyle(fontWeight: FontWeight.w600),
                    ),
                    subtitle: Text('Date: ${_holidays[i].monthDay}'),
                    trailing: IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: 'Remove holiday',
                      onPressed: () => setState(() => _holidays.removeAt(i)),
                    ),
                  ),
                  if (i < _holidays.length - 1) const Divider(height: 1),
                ],
              ],
            ),
          ),
          const SizedBox(height: 24),
          Text(
            'Government Service Information',
            style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
          ),
          const SizedBox(height: 4),
          Text(
            'Descriptions, eligibility details, and application procedures.',
            style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
          ),
          const SizedBox(height: 12),
          ServiceSearchBar(
            controller: _searchController,
            onChanged: (value) => setState(() => _searchQuery = value.trim().toLowerCase()),
            onClear: () => setState(() {
              _searchController.clear();
              _searchQuery = '';
            }),
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final category in GovernmentServiceDirectory.categories)
                ChoiceChip(
                  label: Text(category),
                  selected: _selectedCategory == category,
                  onSelected: (_) => setState(() => _selectedCategory = category),
                ),
            ],
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 6,
            children: [
              for (final type in GovernmentServiceDirectory.applicationTypes)
                FilterChip(
                  label: Text(type),
                  selected: _selectedType == type,
                  onSelected: (_) => setState(() => _selectedType = type),
                ),
            ],
          ),
          const SizedBox(height: 12),
          for (final service in GovernmentServiceDirectory.services.where((service) {
            if (_selectedCategory != 'All' && service.category != _selectedCategory) {
              return false;
            }
            if (_selectedType != 'All' && service.applicationType != _selectedType) {
              return false;
            }
            if (_searchQuery.isEmpty) return true;
            return service.title.toLowerCase().contains(_searchQuery) ||
                service.category.toLowerCase().contains(_searchQuery) ||
                service.description.toLowerCase().contains(_searchQuery) ||
                service.eligibility.toLowerCase().contains(_searchQuery) ||
                service.procedure.any((step) => step.toLowerCase().contains(_searchQuery));
          })) ...[
            Card(
              clipBehavior: Clip.antiAlias,
              child: ExpansionTile(
                leading: Icon(Icons.description_outlined, color: colors.primary),
                title: Text(
                  service.title,
                  style: const TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text(service.category),
                childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                expandedCrossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(service.description, style: theme.textTheme.bodyMedium),
                  const SizedBox(height: 12),
                  Text(
                    'Eligibility',
                    style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    service.eligibility,
                    style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Application Procedure',
                    style: theme.textTheme.labelLarge?.copyWith(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 4),
                  for (var step = 0; step < service.procedure.length; step++)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 4),
                      child: Text(
                        '${step + 1}. ${service.procedure[step]}',
                        style: theme.textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
                      ),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],
          const SizedBox(height: 14),
          const EligibilityChecklistCard(),
          const SizedBox(height: 20),
          const DocumentChecklistCard(),
          const SizedBox(height: 20),
          const ApplicationProcedureCard(),
        ],
      ),
    );
  }
}
