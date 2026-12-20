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
import '../../widgets/torque_segmented.dart';
import '../../widgets/torque_tag.dart';
import '../format.dart';
import '../verification_copy.dart';
import '../../widgets/torque_icon.dart';

Future<void> showAddVehicle(BuildContext context) => Navigator.of(context).push(
  MaterialPageRoute<void>(
    fullscreenDialog: true,
    builder: (_) => const AddVehiclePage(),
  ),
);

enum _Step { vin, confirm }

/// Add vehicle: enter a VIN, decode it (or fill in the details by hand when
/// it can't be decoded), then confirm the odometer and mileage source.
///
/// The design's third step (pairing an OBD-II dongle) isn't built, so this
/// flow has two steps.
class AddVehiclePage extends StatefulWidget {
  const AddVehiclePage({super.key, this.now = DateTime.now});

  final DateTime Function() now;

  @override
  State<AddVehiclePage> createState() => _AddVehiclePageState();
}

class _AddVehiclePageState extends State<AddVehiclePage> {
  _Step _step = _Step.vin;
  final _vin = TextEditingController();
  bool _decoding = false;
  bool _canEnterManually = false;
  String? _error;

  /// The reading the user was already warned about; saving it again goes ahead.
  int? _warnedMiles;

  /// The VIN the user was already warned about; looking it up again goes ahead.
  String? _warnedVin;

  DecodedVehicle? _decoded;
  bool get _manual => _decoded == null;

  // Manual details.
  final _year = TextEditingController();
  final _make = TextEditingController();
  final _model = TextEditingController();
  final _trim = TextEditingController();
  Powertrain _powertrain = Powertrain.gas;

  final _odometer = TextEditingController();
  late UnitSystem _unitSystem = context.read<UserCubit>().state.unitSystem;
  OdometerSource _source = OdometerSource.manual;
  bool _saving = false;

  @override
  void dispose() {
    for (final c in [_vin, _year, _make, _model, _trim, _odometer]) {
      c.dispose();
    }
    super.dispose();
  }

  String get _normalizedVin => normalizeVin(_vin.text);

  @override
  Widget build(BuildContext context) {
    return PopScope(
      // From step 2, back returns to step 1 instead of leaving the flow.
      canPop: _step == _Step.vin,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _step = _Step.vin);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(
                  TorqueSpace.screenX,
                  6,
                  TorqueSpace.screenX,
                  0,
                ),
                child: Row(
                  children: [
                    TorqueIconButton(
                      icon: _step == _Step.vin
                          ? TorqueIcons.x
                          : TorqueIcons.chevronLeft,
                      tooltip: _step == _Step.vin ? 'Close' : 'Back',
                      onPressed: () => Navigator.of(context).maybePop(),
                    ),
                    Expanded(
                      child: Text(
                        'Step ${_step.index + 1} of 2',
                        textAlign: TextAlign.center,
                        style: TorqueText.body(
                          13,
                          weight: FontWeight.w600,
                          color: TorqueColors.neutral700,
                        ),
                      ),
                    ),
                    const SizedBox(width: 44),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 14, 24, 0),
                child: Row(
                  children: [
                    for (var i = 0; i < 2; i++) ...[
                      if (i > 0) const SizedBox(width: 6),
                      Expanded(
                        child: Container(
                          height: 6,
                          decoration: BoxDecoration(
                            color: i <= _step.index
                                ? TorqueColors.accent
                                : TorqueColors.neutral300,
                            borderRadius: BorderRadius.circular(
                              TorqueRadius.pill,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.fromLTRB(24, 22, 24, 16),
                  children: switch (_step) {
                    _Step.vin => _vinStep(),
                    _Step.confirm => _confirmStep(),
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ---- Step 1: VIN ----

  List<Widget> _vinStep() {
    final valid = isPlausibleVin(_normalizedVin);
    return [
      Text('Enter your VIN', style: TorqueText.heading(30)),
      const SizedBox(height: 8),
      Text(
        '17 characters, on the dashboard by the windshield or the driver door jamb.',
        style: TorqueText.body(14, color: TorqueColors.neutral800, height: 1.4),
      ),
      const SizedBox(height: 16),
      TextField(
        controller: _vin,
        autofocus: true,
        textCapitalization: TextCapitalization.characters,
        autocorrect: false,
        maxLength: 20,
        onChanged: (_) => setState(() {
          _error = null;
          _canEnterManually = false;
        }),
        style: TorqueText.body(
          15,
          weight: FontWeight.w600,
        ).copyWith(fontFamily: 'monospace', letterSpacing: .9),
        decoration: InputDecoration(
          labelText: 'VIN',
          counterText: '',
          suffixIcon: valid
              ? const TorqueIcon(
                  TorqueIcons.check,
                  size: 18,
                  color: TorqueColors.accent2_700,
                )
              : null,
        ),
      ),
      if (_error != null) ...[
        const SizedBox(height: 10),
        Text(
          _error!,
          style: TorqueText.body(
            13,
            weight: FontWeight.w600,
            color: TorqueColors.accent700,
          ),
        ),
      ],
      const SizedBox(height: 18),
      TorqueButton(
        label: _decoding ? 'Decoding…' : 'Decode VIN',
        height: 54,
        fontSize: 17,
        expand: true,
        onPressed: valid && !_decoding ? _decode : null,
      ),
      if (_canEnterManually) ...[
        const SizedBox(height: 8),
        TorqueButton(
          label: 'Enter details manually',
          kind: TorqueButtonKind.secondary,
          height: 48,
          expand: true,
          onPressed: () => setState(() {
            _decoded = null;
            _step = _Step.confirm;
          }),
        ),
      ],
    ];
  }

  Future<void> _decode() async {
    final vin = _normalizedVin;
    if (context.read<GarageCubit>().state.vehicles.any((v) => v.vin == vin)) {
      return setState(() => _error = 'That VIN is already in your garage.');
    }
    final findings = verifyVin(vin);
    if (findings.isNotEmpty && _warnedVin != vin) {
      return setState(() {
        _warnedVin = vin;
        _error = '${findingText(findings.first, Units(_unitSystem))} '
            'If it\'s right, tap Decode VIN again.';
      });
    }
    final decoder = context.read<VinDecoder>();
    setState(() {
      _decoding = true;
      _error = null;
      _canEnterManually = false;
    });
    final result = await decoder.decode(vin);
    if (!mounted) return;
    setState(() {
      _decoding = false;
      switch (result) {
        case VinDecoded(:final vehicle):
          _decoded = vehicle;
          _step = _Step.confirm;
        case VinDecodeError(:final failure):
          _canEnterManually = true;
          _error = failure == VinDecodeFailure.unreachable
              ? 'Could not reach the VIN lookup. Check your connection, or enter the details manually.'
              : 'That VIN was not recognised. Check it for typos, or enter the details manually.';
      }
    });
  }

  // ---- Step 2: confirm ----

  List<Widget> _confirmStep() {
    final units = Units(_unitSystem);
    return [
      Text('Confirm the specs', style: TorqueText.heading(30)),
      const SizedBox(height: 16),
      InputDecorator(
        decoration: InputDecoration(
          labelText: 'VIN',
          suffixIcon: _manual
              ? null
              : const TorqueIcon(
                  TorqueIcons.check,
                  size: 18,
                  color: TorqueColors.accent2_700,
                ),
        ),
        child: Text(
          _normalizedVin,
          style: TorqueText.body(
            15,
            weight: FontWeight.w600,
          ).copyWith(fontFamily: 'monospace', letterSpacing: .9),
        ),
      ),
      const SizedBox(height: 16),
      if (_decoded != null)
        _DecodedCard(vehicle: _decoded!)
      else
        ..._manualFields(),
      const SizedBox(height: 16),
      Text(
        'Current odometer',
        style: TorqueText.body(12, color: TorqueColors.neutral700),
      ),
      const SizedBox(height: 6),
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: _odometer,
              keyboardType: TextInputType.number,
              style: TorqueText.body(
                18,
                weight: FontWeight.w600,
              ).copyWith(fontFeatures: const [FontFeature.tabularFigures()]),
              decoration: InputDecoration(
                hintText: '0',
                suffixText: units.distanceUnit,
              ),
            ),
          ),
          const SizedBox(width: 8),
          TorqueSegmented<UnitSystem>(
            expand: false,
            segmentPadding: 12,
            options: const {UnitSystem.imperial: 'mi', UnitSystem.metric: 'km'},
            value: _unitSystem,
            onChanged: (s) => setState(() => _unitSystem = s),
          ),
        ],
      ),
      const SizedBox(height: 16),
      Text(
        'Keep mileage updated from',
        style: TorqueText.body(12, color: TorqueColors.neutral700),
      ),
      const SizedBox(height: 8),
      Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final s in OdometerSource.values)
            _SourceChip(
              label: sourceLabel(s),
              selected: s == _source,
              onTap: () => setState(() => _source = s),
            ),
        ],
      ),
      if (_source != OdometerSource.manual) ...[
        const SizedBox(height: 8),
        Text(
          'Automatic updates are not available yet. Enter the mileage yourself for now.',
          style: TorqueText.body(
            12,
            color: TorqueColors.neutral700,
            height: 1.4,
          ),
        ),
      ],
      if (_error != null) ...[
        const SizedBox(height: 12),
        Text(
          _error!,
          style: TorqueText.body(
            13,
            weight: FontWeight.w600,
            color: TorqueColors.accent700,
          ),
        ),
      ],
      const SizedBox(height: 20),
      TorqueButton(
        label: 'Add vehicle',
        height: 54,
        fontSize: 17,
        expand: true,
        onPressed: _saving ? null : _save,
      ),
    ];
  }

  List<Widget> _manualFields() => [
    Text(
      'We could not decode this VIN, so fill in the basics.',
      style: TorqueText.body(13, color: TorqueColors.neutral700, height: 1.4),
    ),
    const SizedBox(height: 10),
    Row(
      children: [
        SizedBox(
          width: 110,
          child: TextField(
            controller: _year,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(labelText: 'Year'),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: TextField(
            controller: _make,
            textCapitalization: TextCapitalization.words,
            decoration: const InputDecoration(labelText: 'Make'),
          ),
        ),
      ],
    ),
    const SizedBox(height: 10),
    TextField(
      controller: _model,
      textCapitalization: TextCapitalization.words,
      decoration: const InputDecoration(labelText: 'Model'),
    ),
    const SizedBox(height: 10),
    TextField(
      controller: _trim,
      textCapitalization: TextCapitalization.words,
      decoration: const InputDecoration(labelText: 'Trim (optional)'),
    ),
    const SizedBox(height: 10),
    TorqueSegmented<Powertrain>(
      options: const {
        Powertrain.gas: 'Gas',
        Powertrain.hybrid: 'Hybrid',
        Powertrain.ev: 'EV',
      },
      value: _powertrain,
      onChanged: (p) => setState(() => _powertrain = p),
    ),
  ];

  Future<void> _save() async {
    final units = Units(_unitSystem);
    final shown = parseWholeNumber(_odometer.text);
    if (shown == null) {      return setState(
        () => _error = 'Enter the odometer reading as a whole number.',
      );
    }

    final DecodedVehicle details;
    if (_decoded != null) {
      details = _decoded!;
    } else {
      final year = parseWholeNumber(_year.text);
      final maxYear = widget.now().year + 1;
      if (year == null || year < 1981 || year > maxYear) {
        return setState(
          () => _error = 'Enter a model year between 1981 and $maxYear.',
        );
      }
      if (_make.text.trim().isEmpty || _model.text.trim().isEmpty) {
        return setState(() => _error = 'Enter the make and model.');
      }
      details = DecodedVehicle(
        year: year,
        make: _make.text.trim(),
        model: _model.text.trim(),
        trim: _trim.text.trim().isEmpty ? null : _trim.text.trim(),
        powertrain: _powertrain,
      );
    }

    final checkedMiles = units.milesFromDisplay(shown);
    final findings = checkOdometer(
      miles: checkedMiles,
      at: widget.now(),
      now: widget.now(),
      history: const [],
      vehicleYear: details.year,
    );
    if (findings.blocked || (findings.isNotEmpty && _warnedMiles != checkedMiles)) {
      final shownFindings = findings.blocked ? findings.blocks : findings;
      return setState(() {
        _warnedMiles = findings.blocked ? null : checkedMiles;
        _error = [
          for (final f in shownFindings) findingText(f, units),
          if (!findings.blocked) 'If that\'s right, tap Add vehicle again.',
        ].join(' ');
      });
    }

    setState(() {
      _error = null;
      _saving = true;
    });
    final navigator = Navigator.of(context);
    final userCubit = context.read<UserCubit>();
    final garage = context.read<GarageCubit>();
    final now = widget.now();
    final miles = units.milesFromDisplay(shown);

    // Nothing else creates a user yet; the first vehicle does. They can
    // rename themselves in Profile.
    if (userCubit.state.user == null) {
      await userCubit.save(
        User(id: 'user-local', name: 'Driver', unitSystem: _unitSystem),
      );
    }
    await garage.addVehicle(
      Vehicle(
        id: 'v-${now.microsecondsSinceEpoch}',
        vin: _normalizedVin,
        year: details.year,
        make: details.make,
        model: details.model,
        trim: details.trim,
        powertrain: details.powertrain,
        specs: VehicleSpecs(
          engine: details.engine,
          output: details.output,
          transmission: details.transmission,
        ),
        odometerMiles: miles,
        odometerSource: _source,
        lastSync: now,
        odometerHistory: [OdometerReading(now, miles)],
      ),
    );
    navigator.pop();
  }
}

class _DecodedCard extends StatelessWidget {
  const _DecodedCard({required this.vehicle});

  final DecodedVehicle vehicle;

  @override
  Widget build(BuildContext context) {
    final cells = [
      ('Engine', vehicle.engine),
      ('Output', vehicle.output),
      ('Transmission', vehicle.transmission),
    ];
    return TorqueCard(
      radius: 32,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SectionLabel('Decoded', urgent: true),
                    const SizedBox(height: 4),
                    Text(vehicle.displayName, style: TorqueText.heading(22)),
                    if (vehicle.trim != null)
                      Text(
                        vehicle.trim!,
                        style: TorqueText.body(
                          13,
                          color: TorqueColors.neutral700,
                          height: 1.3,
                        ),
                      ),
                  ],
                ),
              ),
              TorqueTag(switch (vehicle.powertrain) {
                Powertrain.gas => 'Gas',
                Powertrain.hybrid => 'Hybrid',
                Powertrain.ev => 'EV',
              }, kind: TorqueTagKind.accent2),
            ],
          ),
          const SizedBox(height: 14),
          Wrap(
            runSpacing: 12,
            children: [
              for (final (label, value) in cells)
                FractionallySizedBox(
                  widthFactor: .5,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        label,
                        style: TorqueText.body(
                          11,
                          color: TorqueColors.neutral700,
                          height: 1.3,
                        ),
                      ),
                      Text(
                        value ?? '—',
                        style: TorqueText.body(
                          13,
                          weight: FontWeight.w600,
                          height: 1.3,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SourceChip extends StatelessWidget {
  const _SourceChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    selected: selected,
    label: label,
    excludeSemantics: true,
    child: Material(
      color: selected ? TorqueColors.accentFill : Colors.transparent,
      shape: StadiumBorder(
        side: selected
            ? BorderSide.none
            : const BorderSide(color: TorqueColors.accent),
      ),
      child: InkWell(
        customBorder: const StadiumBorder(),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          child: Text(
            label,
            style: TorqueText.body(
              13,
              weight: FontWeight.w600,
              color: selected ? TorqueColors.bg : TorqueColors.accent700,
              height: 1.3,
            ),
          ),
        ),
      ),
    ),
  );
}
