import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/garage_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../format.dart';
import '../../widgets/torque_icon.dart';

Future<void> _sheet(BuildContext context, Widget child) =>
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: TorqueColors.bg,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(TorqueRadius.hero),
        ),
      ),
      builder: (_) => child,
    );

Future<void> showEditVehicle(BuildContext context, Vehicle vehicle) =>
    _sheet(context, _EditVehicle(vehicle: vehicle));

Future<void> showAddMod(BuildContext context, Vehicle vehicle) =>
    _sheet(context, _AddMod(vehicle: vehicle));

class _SheetBody extends StatelessWidget {
  const _SheetBody({
    required this.title,
    required this.children,
    required this.error,
    required this.onSave,
    required this.saveLabel,
  });

  final String title;
  final List<Widget> children;
  final String? error;
  final VoidCallback onSave;
  final String saveLabel;

  @override
  Widget build(BuildContext context) => Padding(
    padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
    child: SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(
        TorqueSpace.screenX,
        20,
        TorqueSpace.screenX,
        20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(title, style: TorqueText.heading(26)),
          const SizedBox(height: 14),
          ...children,
          if (error != null) ...[
            const SizedBox(height: 10),
            Text(
              error!,
              style: TorqueText.body(
                13,
                weight: FontWeight.w600,
                color: TorqueColors.accent700,
              ),
            ),
          ],
          const SizedBox(height: 18),
          TorqueButton(
            label: saveLabel,
            height: 50,
            fontSize: 16,
            expand: true,
            onPressed: onSave,
          ),
        ],
      ),
    ),
  );
}

Widget _gap() => const SizedBox(height: 10);

class _EditVehicle extends StatefulWidget {
  const _EditVehicle({required this.vehicle});

  final Vehicle vehicle;

  @override
  State<_EditVehicle> createState() => _EditVehicleState();
}

class _EditVehicleState extends State<_EditVehicle> {
  late final Units _units = Units(context.read<UserCubit>().state.unitSystem);
  late final VehicleSpecs _s = widget.vehicle.specs;
  late final _plate = TextEditingController(text: widget.vehicle.plate);
  late final _engine = TextEditingController(text: _s.engine);
  late final _output = TextEditingController(text: _s.output);
  late final _transmission = TextEditingController(text: _s.transmission);
  late final _oil = TextEditingController(text: _s.oilSpec);
  late final _coolant = TextEditingController(text: _s.coolant);
  late final _tires = TextEditingController(text: _s.tires);
  late final String _frontShown = _s.pressureFront == null
      ? ''
      : '${_units.pressure(_s.pressureFront!)}';
  late final String _rearShown = _s.pressureRear == null
      ? ''
      : '${_units.pressure(_s.pressureRear!)}';
  late final _front = TextEditingController(text: _frontShown);
  late final _rear = TextEditingController(text: _rearShown);
  String? _error;

  @override
  void dispose() {
    for (final c in [
      _plate,
      _engine,
      _output,
      _transmission,
      _oil,
      _coolant,
      _tires,
      _front,
      _rear,
    ]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _SheetBody(
    title: 'Edit vehicle',
    saveLabel: 'Save',
    error: _error,
    onSave: _save,
    children: [
      TextField(
        controller: _plate,
        textCapitalization: TextCapitalization.characters,
        decoration: const InputDecoration(labelText: 'Plate (optional)'),
      ),
      _gap(),
      TextField(
        controller: _engine,
        decoration: const InputDecoration(labelText: 'Engine'),
      ),
      _gap(),
      TextField(
        controller: _output,
        decoration: const InputDecoration(labelText: 'Output'),
      ),
      _gap(),
      TextField(
        controller: _transmission,
        decoration: const InputDecoration(labelText: 'Transmission'),
      ),
      _gap(),
      TextField(
        controller: _oil,
        decoration: const InputDecoration(labelText: 'Engine oil'),
      ),
      _gap(),
      TextField(
        controller: _coolant,
        decoration: const InputDecoration(labelText: 'Coolant'),
      ),
      _gap(),
      TextField(
        controller: _tires,
        decoration: const InputDecoration(labelText: 'Tires (fitted)'),
      ),
      _gap(),
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: _front,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Front (${_units.pressureUnit})',
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _rear,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Rear (${_units.pressureUnit})',
              ),
            ),
          ),
        ],
      ),
    ],
  );

  String? _text(TextEditingController c) =>
      c.text.trim().isEmpty ? null : c.text.trim();

  /// Stored PSI for a pressure field. Unchanged text keeps the stored value,
  /// so a metric round trip does not drift (220 kPa -> 32 psi -> 221 kPa).
  ({bool ok, int? psi}) _pressure(
    TextEditingController c,
    String shown,
    int? stored,
  ) {
    final text = c.text.trim();
    if (text == shown) return (ok: true, psi: stored);
    if (text.isEmpty) return (ok: true, psi: null);
    final n = parseWholeNumber(text);
    if (n == null || n == 0) return (ok: false, psi: null);
    return (
      ok: true,
      psi: _units.isMetric ? kpaToPsi(n.toDouble()).round() : n,
    );
  }

  Future<void> _save() async {
    final front = _pressure(_front, _frontShown, _s.pressureFront);
    final rear = _pressure(_rear, _rearShown, _s.pressureRear);
    if (!front.ok || !rear.ok) {
      return setState(
        () => _error =
            'Enter tire pressures as whole numbers, or leave them blank.',
      );
    }
    final v = widget.vehicle;
    final navigator = Navigator.of(context);
    // Built directly so a field can be cleared.
    await context.read<GarageCubit>().saveVehicle(
      Vehicle(
        id: v.id,
        vin: v.vin,
        year: v.year,
        make: v.make,
        model: v.model,
        trim: v.trim,
        powertrain: v.powertrain,
        specs: VehicleSpecs(
          engine: _text(_engine),
          output: _text(_output),
          transmission: _text(_transmission),
          oilSpec: _text(_oil),
          coolant: _text(_coolant),
          tires: _text(_tires),
          pressureFront: front.psi,
          pressureRear: rear.psi,
        ),
        odometerMiles: v.odometerMiles,
        odometerSource: v.odometerSource,
        lastSync: v.lastSync,
        plate: _text(_plate),
        mods: v.mods,
        odometerHistory: v.odometerHistory,
      ),
    );
    navigator.pop();
  }
}

class _AddMod extends StatefulWidget {
  const _AddMod({required this.vehicle});

  final Vehicle vehicle;

  @override
  State<_AddMod> createState() => _AddModState();
}

class _AddModState extends State<_AddMod> {
  late final Units _units = Units(context.read<UserCubit>().state.unitSystem);
  final _name = TextEditingController();
  late final _mileage = TextEditingController(
    text: '${_units.distance(widget.vehicle.odometerMiles)}',
  );
  final _itemName = TextEditingController();
  final _itemDistance = TextEditingController();
  final _itemMonths = TextEditingController();
  late DateTime _date = DateTime.now();
  String? _error;

  @override
  void dispose() {
    for (final c in [_name, _mileage, _itemName, _itemDistance, _itemMonths]) {
      c.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _SheetBody(
    title: 'Add a mod',
    saveLabel: 'Add mod',
    error: _error,
    onSave: _save,
    children: [
      TextField(
        controller: _name,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(labelText: 'Mod (e.g. Coilovers)'),
      ),
      _gap(),
      Row(
        children: [
          Expanded(
            child: InkWell(
              onTap: _pickDate,
              borderRadius: BorderRadius.circular(TorqueRadius.pill),
              child: InputDecorator(
                decoration: const InputDecoration(
                  labelText: 'Installed',
                  suffixIcon: TorqueIcon(TorqueIcons.calendar, size: 18),
                ),
                child: Text(
                  formatDate(_date),
                  style: TorqueText.body(15, height: 1.3),
                ),
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _mileage,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'At (${_units.distanceUnit})',
              ),
            ),
          ),
        ],
      ),
      const SizedBox(height: 16),
      const SectionLabel('Adds a maintenance item (optional)'),
      _gap(),
      TextField(
        controller: _itemName,
        textCapitalization: TextCapitalization.sentences,
        decoration: const InputDecoration(labelText: 'Item (e.g. Alignment)'),
      ),
      _gap(),
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: _itemDistance,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Every (${_units.distanceUnit})',
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _itemMonths,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Or every (months)'),
            ),
          ),
        ],
      ),
    ],
  );

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(now.year - 30),
      lastDate: now,
    );
    if (picked != null) setState(() => _date = picked);
  }

  Future<void> _save() async {
    final name = _name.text.trim();
    if (name.isEmpty) return setState(() => _error = 'Name the mod.');
    final shownMiles = parseWholeNumber(_mileage.text);
    if (shownMiles == null) {      return setState(
        () => _error = 'Enter the odometer reading as a whole number.',
      );
    }

    final itemName = _itemName.text.trim();
    final distance = _itemDistance.text.trim().isEmpty
        ? null
        : parseWholeNumber(_itemDistance.text);
    final months = _itemMonths.text.trim().isEmpty
        ? null
        : parseWholeNumber(_itemMonths.text);
    final badInterval =
        (_itemDistance.text.trim().isNotEmpty &&
            (distance == null || distance == 0)) ||
        (_itemMonths.text.trim().isNotEmpty && (months == null || months == 0));
    if (badInterval) {      return setState(
        () => _error = 'Enter intervals as whole numbers greater than zero.',
      );
    }
    if (itemName.isNotEmpty && distance == null && months == null) {
      return setState(
        () => _error = 'Give the item a distance or time interval.',
      );
    }
    if (itemName.isEmpty && (distance != null || months != null)) {
      return setState(
        () => _error = 'Name the maintenance item, or clear its interval.',
      );
    }

    final id = 'mod-${DateTime.now().microsecondsSinceEpoch}';
    final navigator = Navigator.of(context);
    await context.read<GarageCubit>().addMod(
      widget.vehicle.id,
      Mod(
        id: id,
        name: name,
        installedOn: _date,
        installedAtMileage: _units.milesFromDisplay(shownMiles),
        scheduleAdditions: [
          if (itemName.isNotEmpty)
            ServiceItemTemplate(
              key: itemName.toLowerCase().replaceAll(
                RegExp(r'[^a-z0-9]+'),
                '-',
              ),
              name: itemName,
              category: ServiceCategory.other,
              distanceIntervalMiles: distance == null
                  ? null
                  : _units.milesFromDisplay(distance),
              timeInterval: months == null ? null : Duration(days: months * 30),
            ),
        ],
      ),
    );
    navigator.pop();
  }
}
