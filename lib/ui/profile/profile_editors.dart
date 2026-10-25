import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/domain.dart';
import '../../domain/units.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../format.dart';
import 'profile_view_model.dart';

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

Future<void> showEditProfile(BuildContext context) =>
    _sheet(context, const _EditProfile());

Future<void> showEditReminderLead(BuildContext context) =>
    _sheet(context, const _EditLead());

Future<void> showEditQuietHours(BuildContext context) =>
    _sheet(context, const _EditQuietHours());

class _SheetBody extends StatelessWidget {
  const _SheetBody({
    required this.title,
    required this.children,
    required this.error,
    required this.onSave,
  });

  final String title;
  final List<Widget> children;
  final String? error;
  final VoidCallback onSave;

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
            label: 'Save',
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

class _EditProfile extends StatefulWidget {
  const _EditProfile();

  @override
  State<_EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<_EditProfile> {
  late final User _user = context.read<UserCubit>().state.user!;
  late final _name = TextEditingController(text: _user.name);
  late final _email = TextEditingController(text: _user.email);
  late final _city = TextEditingController(text: _user.city);
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _city.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _SheetBody(
    title: 'Edit profile',
    error: _error,
    onSave: _save,
    children: [
      TextField(
        controller: _name,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(labelText: 'Name'),
      ),
      const SizedBox(height: 10),
      TextField(
        controller: _email,
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(labelText: 'Email (optional)'),
      ),
      const SizedBox(height: 10),
      TextField(
        controller: _city,
        textCapitalization: TextCapitalization.words,
        decoration: const InputDecoration(labelText: 'City (optional)'),
      ),
    ],
  );

  Future<void> _save() async {
    final name = _name.text.trim();
    if (name.isEmpty) return setState(() => _error = 'Enter your name.');
    final email = _email.text.trim(), city = _city.text.trim();
    if (email.isNotEmpty &&
        !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(email)) {
      return setState(() => _error = 'Enter a valid email, or leave it blank.');
    }
    final navigator = Navigator.of(context);
    // Built directly (not copyWith) so a field can be cleared.
    await context.read<UserCubit>().save(
      User(
        id: _user.id,
        name: name,
        email: email.isEmpty ? null : email,
        city: city.isEmpty ? null : city,
        unitSystem: _user.unitSystem,
        reminders: _user.reminders,
      ),
    );
    navigator.pop();
  }
}

class _EditLead extends StatefulWidget {
  const _EditLead();

  @override
  State<_EditLead> createState() => _EditLeadState();
}

class _EditLeadState extends State<_EditLead> {
  late final UserState _state = context.read<UserCubit>().state;
  late final Units _units = Units(_state.unitSystem);
  late final _distance = TextEditingController(
    text: _units.distance(_state.reminders.leadDistanceMiles).toString(),
  );
  late final _days = TextEditingController(
    text: _state.reminders.leadTime.inDays.toString(),
  );
  String? _error;

  @override
  void dispose() {
    _distance.dispose();
    _days.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => _SheetBody(
    title: 'Remind me ahead by',
    error: _error,
    onSave: _save,
    children: [
      Text(
        'An item shows as due soon, and you get a reminder, when it is this close to its interval. Whichever comes first applies.',
        style: TorqueText.body(13, color: TorqueColors.neutral700, height: 1.4),
      ),
      const SizedBox(height: 14),
      Row(
        children: [
          Expanded(
            child: TextField(
              controller: _distance,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Distance (${_units.distanceUnit})',
              ),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              controller: _days,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(labelText: 'Days'),
            ),
          ),
        ],
      ),
    ],
  );

  Future<void> _save() async {
    final distance = parseWholeNumber(_distance.text),
        days = parseWholeNumber(_days.text);
    if (distance == null || days == null || distance < 1 || days < 1) {
      return setState(() => _error = 'Enter whole numbers greater than zero.');
    }
    final navigator = Navigator.of(context);
    await context.read<UserCubit>().updateReminders(
      _state.reminders.copyWith(
        leadDistanceMiles: _units.milesFromDisplay(distance),
        leadTime: Duration(days: days),
      ),
    );
    navigator.pop();
  }
}

class _EditQuietHours extends StatefulWidget {
  const _EditQuietHours();

  @override
  State<_EditQuietHours> createState() => _EditQuietHoursState();
}

class _EditQuietHoursState extends State<_EditQuietHours> {
  late final ReminderSettings _settings = context
      .read<UserCubit>()
      .state
      .reminders;
  late bool _on =
      _settings.quietHoursStartMinute != null &&
      _settings.quietHoursEndMinute != null;
  late int _start = _settings.quietHoursStartMinute ?? 22 * 60;
  late int _end = _settings.quietHoursEndMinute ?? 7 * 60;

  @override
  Widget build(BuildContext context) => _SheetBody(
    title: 'Quiet hours',
    error: _on && _start == _end ? 'Start and end must differ.' : null,
    onSave: _save,
    children: [
      Text(
        'Reminders that fall in this window wait until it ends.',
        style: TorqueText.body(13, color: TorqueColors.neutral700, height: 1.4),
      ),
      const SizedBox(height: 8),
      SwitchListTile(
        contentPadding: EdgeInsets.zero,
        title: Text(
          'Use quiet hours',
          style: TorqueText.body(14, weight: FontWeight.w600),
        ),
        value: _on,
        onChanged: (v) => setState(() => _on = v),
      ),
      if (_on) ...[
        _TimeRow(
          label: 'From',
          minutes: _start,
          onPicked: (m) => setState(() => _start = m),
        ),
        const SizedBox(height: 8),
        _TimeRow(
          label: 'Until',
          minutes: _end,
          onPicked: (m) => setState(() => _end = m),
        ),
      ],
    ],
  );

  Future<void> _save() async {
    if (_on && _start == _end) return setState(() {});
    final navigator = Navigator.of(context);
    await context.read<UserCubit>().updateReminders(
      _on
          ? _settings.copyWith(
              quietHoursStartMinute: _start,
              quietHoursEndMinute: _end,
            )
          : _settings.copyWith(clearQuietHours: true),
    );
    navigator.pop();
  }
}

class _TimeRow extends StatelessWidget {
  const _TimeRow({
    required this.label,
    required this.minutes,
    required this.onPicked,
  });

  final String label;
  final int minutes;
  final ValueChanged<int> onPicked;

  @override
  Widget build(BuildContext context) => InkWell(
    borderRadius: BorderRadius.circular(TorqueRadius.pill),
    onTap: () async {
      final t = await showTimePicker(
        context: context,
        initialTime: TimeOfDay(hour: minutes ~/ 60, minute: minutes % 60),
      );
      if (t != null) onPicked(t.hour * 60 + t.minute);
    },
    child: InputDecorator(
      decoration: InputDecoration(labelText: label),
      child: Text(
        formatQuietHours(minutes, minutes + 1).split(' – ').first,
        style: TorqueText.body(15, height: 1.3),
      ),
    ),
  );
}
