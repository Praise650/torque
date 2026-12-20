import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/garage_cubit.dart';
import '../../state/schedule_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_segmented.dart';
import '../format.dart';
import '../verification_copy.dart';
import '../../widgets/torque_icon.dart';

/// Opens the log-service form. [itemIds] are checked on open; pass none to
/// start with nothing selected (the "+" button).
Future<void> showLogService(BuildContext context, {List<String> itemIds = const []}) =>
    Navigator.of(context).push(logServiceRoute(itemIds));

/// The log-service route, for callers that replace their own route with it.
Route<void> logServiceRoute(List<String> itemIds) => MaterialPageRoute<void>(
      fullscreenDialog: true,
      builder: (_) => LogServicePage(initialItemIds: itemIds),
    );

class LogServicePage extends StatefulWidget {
  const LogServicePage({super.key, this.initialItemIds = const [], this.now = DateTime.now});

  final List<String> initialItemIds;
  final DateTime Function() now;

  @override
  State<LogServicePage> createState() => _LogServicePageState();
}

class _LogServicePageState extends State<LogServicePage> {
  late final Set<String> _selected = {...widget.initialItemIds};
  late DateTime _date = widget.now();
  final _mileage = TextEditingController();
  final _cost = TextEditingController();
  final _shop = TextEditingController();
  final _notes = TextEditingController();
  bool _diy = true;
  bool _saving = false;
  bool _mileageSeeded = false;
  String? _error;

  /// What the checks found on the last save attempt, and the form contents
  /// they were found for. Warnings are only acknowledged for that exact form;
  /// changing anything asks again.
  List<Finding> _findings = const [];
  String? _checkedFor;

  String get _formKey => [
        (_selected.toList()..sort()).join(','),
        _date.toIso8601String(),
        _mileage.text,
        _cost.text,
      ].join('|');

  @override
  void initState() {
    super.initState();
    // The button and the findings box depend on the form's contents.
    _mileage.addListener(_onEdited);
    _cost.addListener(_onEdited);
  }

  void _onEdited() {
    if (_checkedFor != null && mounted) setState(() {});
  }

  @override
  void dispose() {
    _mileage.dispose();
    _cost.dispose();
    _shop.dispose();
    _notes.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final vehicle = context.watch<GarageCubit>().state.selected;
    final schedule = context.watch<ScheduleCubit>().state;
    final units = Units(context.watch<UserCubit>().state.unitSystem);

    if (vehicle == null) return const Scaffold(body: SizedBox.shrink());
    if (!_mileageSeeded) {
      _mileage.text = Units.groupDigits(units.distance(vehicle.odometerMiles));
      _mileageSeeded = true;
    }

    final count = _selected.length;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 8, TorqueSpace.screenX, 24),
                children: [
                  Row(
                    children: [
                      TorqueIconButton(
                        icon: TorqueIcons.x,
                        tooltip: 'Close',
                        onPressed: () => Navigator.of(context).maybePop(),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Log service', style: TorqueText.heading(30)),
                            Text(vehicle.displayName,
                                style: TorqueText.body(13, color: TorqueColors.neutral700, height: 1.3)),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: TorqueSpace.blockGap),
                  const SectionLabel('What was done'),
                  const SizedBox(height: 10),
                  if (schedule.entries.isEmpty)
                    Text('This vehicle has no scheduled items.',
                        style: TorqueText.body(13, color: TorqueColors.neutral700))
                  else
                    for (final e in schedule.entries)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8),
                        child: _ItemRow(
                          entry: e,
                          units: units,
                          selected: _selected.contains(e.item.id),
                          onToggle: () => setState(() {
                            _selected.contains(e.item.id) ? _selected.remove(e.item.id) : _selected.add(e.item.id);
                          }),
                        ),
                      ),
                  const SizedBox(height: TorqueSpace.blockGap),
                  const SectionLabel('When'),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Expanded(child: _DateField(date: _date, onTap: _pickDate)),
                      const SizedBox(width: 10),
                      Expanded(
                        child: TextField(
                          controller: _mileage,
                          keyboardType: TextInputType.number,
                          decoration: InputDecoration(labelText: 'Odometer (${units.distanceUnit})'),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: TorqueSpace.blockGap),
                  const SectionLabel('Done by'),
                  const SizedBox(height: 10),
                  TorqueSegmented<bool>(
                    options: const {true: 'DIY', false: 'Shop'},
                    value: _diy,
                    onChanged: (v) => setState(() => _diy = v),
                  ),
                  if (!_diy) ...[
                    const SizedBox(height: 10),
                    TextField(
                      controller: _shop,
                      textCapitalization: TextCapitalization.words,
                      decoration: const InputDecoration(labelText: 'Shop name'),
                    ),
                  ],
                  const SizedBox(height: 10),
                  TextField(
                    controller: _cost,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: const InputDecoration(labelText: 'Total cost (optional)', prefixText: r'$ '),
                  ),
                  const SizedBox(height: 10),
                  TextField(
                    controller: _notes,
                    minLines: 2,
                    maxLines: 4,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: InputDecoration(
                      labelText: 'Notes (optional)',
                      border: _roundedBorder(TorqueColors.divider),
                      enabledBorder: _roundedBorder(TorqueColors.divider),
                      focusedBorder: _roundedBorder(TorqueColors.accent, width: 2),
                    ),
                  ),
                  if (_findings.isNotEmpty && _checkedFor == _formKey) ...[
                    const SizedBox(height: 12),
                    _FindingsBox(findings: _findings, units: units),
                  ],
                  if (_error != null) ...[
                    const SizedBox(height: 10),
                    Text(_error!, style: TorqueText.body(13, weight: FontWeight.w600, color: TorqueColors.accent700)),
                  ],
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(TorqueSpace.screenX, 8, TorqueSpace.screenX, 12),
              child: TorqueButton(
                label: count == 0
                    ? 'Select what was done'
                    : _checkedFor == _formKey && _findings.isNotEmpty && !_findings.blocked
                        ? 'Save anyway'
                        : 'Log $count ${count == 1 ? 'service' : 'services'}',
                height: 52,
                fontSize: 16,
                expand: true,
                onPressed: count == 0 || _saving ? null : () => _save(units, vehicle),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _pickDate() async {
    final now = widget.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(now.year - 30),
      lastDate: now,
    );
    if (picked == null) return;
    // Keep the time of day so two logs on one date get distinct ids.
    setState(() => _date = DateTime(picked.year, picked.month, picked.day, now.hour, now.minute, now.second,
        now.millisecond, now.microsecond));
  }

  Future<void> _save(Units units, Vehicle vehicle) async {
    final shownMiles = parseWholeNumber(_mileage.text);
    if (shownMiles == null) return setState(() => _error = 'Enter the odometer reading as a whole number.');

    int? cents;
    if (_cost.text.trim().isNotEmpty) {
      cents = parseCostCents(_cost.text);
      if (cents == null) return setState(() => _error = 'Enter the cost like 89 or 89.50.');
    }
    final shop = _shop.text.trim();
    if (!_diy && shop.isEmpty) return setState(() => _error = 'Enter the shop name, or choose DIY.');

    final miles = units.milesFromDisplay(shownMiles);
    final cubit = context.read<ScheduleCubit>();
    final findings = cubit.verifyLog(_selected.toList(), mileage: miles, date: _date, costCents: cents);
    final acknowledged = _checkedFor == _formKey && !_findings.blocked;
    if (findings.blocked || (findings.isNotEmpty && !acknowledged)) {
      return setState(() {
        _error = null;
        _findings = findings;
        _checkedFor = _formKey;
      });
    }

    setState(() {
      _error = null;
      _saving = true;
    });
    final navigator = Navigator.of(context);
    final messenger = ScaffoldMessenger.of(context);
    try {
      final depleted = await cubit.logService(
            _selected.toList(),
            mileage: miles,
            acknowledgedWarnings: true,
            date: _date,
            costCents: cents,
            shop: _diy ? null : shop,
            notes: _notes.text.trim().isEmpty ? null : _notes.text.trim(),
          );
      navigator.pop();
      if (depleted.isNotEmpty) {
        messenger.showSnackBar(SnackBar(
          content: Text('Out of stock: ${depleted.map((p) => p.name).join(', ')}. Restock before the next service.'),
        ));
      }
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _saving = false;
        _error = 'Could not save this service. Try again.';
      });
    }
  }
}

OutlineInputBorder _roundedBorder(Color color, {double width = 1}) => OutlineInputBorder(
      borderRadius: BorderRadius.circular(TorqueRadius.row),
      borderSide: BorderSide(color: color, width: width),
    );

/// The checks' findings under the form: red for what blocks saving, amber
/// for what only needs a second look.
class _FindingsBox extends StatelessWidget {
  const _FindingsBox({required this.findings, required this.units});

  final List<Finding> findings;
  final Units units;

  @override
  Widget build(BuildContext context) {
    final blocked = findings.blocked;
    final shown = blocked ? findings.blocks : findings;
    return Semantics(
      liveRegion: true,
      container: true,
      child: TorqueCard(
        color: blocked ? TorqueColors.accent100 : TorqueColors.neutral100,
        borderColor: blocked ? TorqueColors.accent300 : TorqueColors.divider,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(findingsHeading(findings),
                style: TorqueText.body(13, weight: FontWeight.w700, color: TorqueColors.accent700)),
            for (final f in shown)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(findingText(f, units), style: TorqueText.body(13, height: 1.35)),
              ),
            if (!blocked) ...[
              const SizedBox(height: 8),
              Text('If it\'s right, save it as it is. Otherwise change it above.',
                  style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.35)),
            ],
          ],
        ),
      ),
    );
  }
}

class _ItemRow extends StatelessWidget {
  const _ItemRow({required this.entry, required this.units, required this.selected, required this.onToggle});

  final ScheduleEntry entry;
  final Units units;
  final bool selected;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      checked: selected,
      inMutuallyExclusiveGroup: false,
      child: TorqueCard(
        color: selected ? TorqueColors.accent100 : TorqueColors.neutral100,
        borderColor: selected ? TorqueColors.accent300 : null,
        radius: TorqueRadius.row,
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        onTap: onToggle,
        child: Row(
          children: [
            Container(
              width: 24,
              height: 24,
              decoration: BoxDecoration(
                color: selected ? TorqueColors.accent : Colors.transparent,
                shape: BoxShape.circle,
                border: selected ? null : Border.all(color: TorqueColors.neutral500, width: 2),
              ),
              child: selected
                  ? const TorqueIcon(
                      TorqueIcons.check,
                      size: 16,
                      color: TorqueColors.bg,
                    )
                  : null,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(entry.item.name, style: TorqueText.body(14, weight: FontWeight.w700, height: 1.3)),
                  Text(dueLine(entry.status, units),
                      style: TorqueText.body(12, color: TorqueColors.neutral700, height: 1.3)),
                ],
              ),
            ),
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: entry.status.status.ui.color, shape: BoxShape.circle),
            ),
          ],
        ),
      ),
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.date, required this.onTap});

  final DateTime date;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(TorqueRadius.pill),
      child: InputDecorator(
        decoration: const InputDecoration(
          labelText: 'Date',
          suffixIcon: TorqueIcon(TorqueIcons.calendar, size: 18),
        ),
        child: Text(formatDate(date), style: TorqueText.body(15, height: 1.3)),
      ),
    );
  }
}
