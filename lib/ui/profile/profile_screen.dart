import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/domain.dart';
import '../../state/garage_cubit.dart';
import '../../state/reminder_cubit.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';
import '../../widgets/torque_card.dart';
import '../../widgets/torque_link.dart';
import '../../widgets/torque_segmented.dart';
import '../../widgets/torque_tag.dart';
import '../add_vehicle/add_vehicle_page.dart';
import '../vehicle/vehicle_details_page.dart';
import 'export_sheet.dart';
import 'profile_editors.dart';
import 'profile_view_model.dart';

/// Profile: connects the cubits to [ProfileView].
class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<UserCubit>().state;
    final garage = context.watch<GarageCubit>().state;
    if (!user.loaded || !garage.loaded) return const SizedBox.shrink();

    final denied =
        context.watch<ReminderCubit>().state.permission ==
        ReminderPermission.denied;
    final model = ProfileViewModel.from(
      user: user,
      garage: garage,
      notificationsDenied: denied,
    );
    if (model == null) return const _NoProfile();

    final cubit = context.read<UserCubit>();
    return ProfileView(
      model: model,
      onEdit: () => showEditProfile(context),
      onEditLead: () => showEditReminderLead(context),
      onEditQuietHours: () => showEditQuietHours(context),
      onTogglePush: (on) =>
          cubit.updateReminders(user.reminders.copyWith(pushEnabled: on)),
      onUnits: cubit.setUnitSystem,
      onOpenVehicle: (id) => showVehicleDetails(context, id),
      onAddVehicle: () => showAddVehicle(context),
      onExport: () => showExportHistory(context),
    );
  }
}

class ProfileView extends StatelessWidget {
  const ProfileView({
    super.key,
    required this.model,
    this.onEdit,
    this.onEditLead,
    this.onEditQuietHours,
    this.onTogglePush,
    this.onUnits,
    this.onAddVehicle,
    this.onOpenVehicle,
    this.onExport,
  });

  final ProfileViewModel model;
  final VoidCallback? onEdit;
  final VoidCallback? onEditLead;
  final VoidCallback? onEditQuietHours;
  final ValueChanged<bool>? onTogglePush;
  final ValueChanged<UnitSystem>? onUnits;
  final ValueChanged<String>? onOpenVehicle;

  /// Shows the "Export service history" button when set.
  final VoidCallback? onExport;

  /// Shows the "+ Add" link when set.
  final VoidCallback? onAddVehicle;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(
        TorqueSpace.screenX,
        8,
        TorqueSpace.screenX,
        24,
      ),
      children: [
        _Header(model: model, onEdit: onEdit),
        const SizedBox(height: TorqueSpace.blockGap),
        _SectionHeader(
          'Vehicles',
          action: onAddVehicle == null ? null : ('+ Add', onAddVehicle!),
        ),
        const SizedBox(height: 10),
        TorqueCard(
          radius: TorqueRadius.lg,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: model.vehicles.isEmpty
              ? Padding(
                  padding: const EdgeInsets.symmetric(vertical: 12),
                  child: Text(
                    'No vehicles yet.',
                    style: TorqueText.body(13, color: TorqueColors.neutral700),
                  ),
                )
              : Column(
                  children: [
                    for (final (i, v) in model.vehicles.indexed)
                      _VehicleRow(
                        row: v,
                        index: i,
                        divider: i < model.vehicles.length - 1,
                        onTap: onOpenVehicle == null
                            ? null
                            : () => onOpenVehicle!(v.id),
                      ),
                  ],
                ),
        ),
        const SizedBox(height: TorqueSpace.blockGap),
        const _SectionHeader('Reminders'),
        const SizedBox(height: 10),
        TorqueCard(
          radius: TorqueRadius.lg,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: Column(
            children: [
              _SettingRow(
                label: 'Push notifications',
                divider: true,
                trailing: Switch(
                  value: model.pushEnabled,
                  onChanged: onTogglePush,
                ),
              ),
              if (model.notificationsBlocked)
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Text(
                    'Notifications are blocked for Torque. Turn them on in your device settings to get reminders.',
                    style: TorqueText.body(
                      12,
                      weight: FontWeight.w600,
                      color: TorqueColors.accent700,
                      height: 1.4,
                    ),
                  ),
                ),
              _SettingRow(
                label: 'Remind me ahead by',
                divider: true,
                onTap: onEditLead,
                trailing: Text(model.leadLabel, style: _value),
              ),
              _SettingRow(
                label: 'Quiet hours',
                divider: true,
                onTap: onEditQuietHours,
                trailing: Text(model.quietHoursLabel, style: _value),
              ),
              _SettingRow(
                label: 'Recall checks',
                trailing: Text(model.recallLabel, style: _value),
              ),
            ],
          ),
        ),
        const SizedBox(height: TorqueSpace.blockGap),
        const _SectionHeader('Preferences'),
        const SizedBox(height: 10),
        TorqueCard(
          radius: TorqueRadius.lg,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          child: _SettingRow(
            label: 'Units',
            trailing: TorqueSegmented<UnitSystem>(
              expand: false,
              segmentPadding: 10,
              options: const {
                UnitSystem.imperial: 'mi · °F',
                UnitSystem.metric: 'km · °C',
              },
              value: model.unitSystem,
              onChanged: (s) => onUnits?.call(s),
            ),
          ),
        ),
        if (onExport != null) ...[
          const SizedBox(height: TorqueSpace.blockGap),
          TorqueButton(
            label: 'Export service history',
            kind: TorqueButtonKind.secondary,
            height: 50,
            expand: true,
            onPressed: onExport,
          ),
        ],
      ],
    );
  }
}

final _value = TorqueText.body(14, color: TorqueColors.neutral700, height: 1.3);

class _Header extends StatelessWidget {
  const _Header({required this.model, this.onEdit});

  final ProfileViewModel model;
  final VoidCallback? onEdit;

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Positioned(
            right: -60,
            top: -40,
            child: Container(
              width: 170,
              height: 170,
              decoration: const BoxDecoration(
                color: TorqueColors.accent2_200,
                shape: BoxShape.circle,
              ),
            ),
          ),
          Row(
            children: [
              Container(
                width: 72,
                height: 72,
                alignment: Alignment.center,
                decoration: const BoxDecoration(
                  color: TorqueColors.accent300,
                  shape: BoxShape.circle,
                ),
                child: Text(
                  model.initials,
                  style: TorqueText.heading(28, color: TorqueColors.accent900),
                ),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(model.name, style: TorqueText.heading(22)),
                    if (model.contactLine.isNotEmpty)
                      Text(
                        model.contactLine,
                        style: TorqueText.body(
                          13,
                          color: TorqueColors.neutral700,
                          height: 1.3,
                        ),
                      ),
                  ],
                ),
              ),
              const SizedBox(width: 8),
              TorqueButton(
                label: 'Edit',
                kind: TorqueButtonKind.secondary,
                height: 36,
                fontSize: 13,
                onPressed: onEdit,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader(this.title, {this.action});

  final String title;
  final (String, VoidCallback)? action;

  @override
  Widget build(BuildContext context) => Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [
      Semantics(
        header: true,
        child: Text(title, style: TorqueText.heading(20)),
      ),
      if (action != null) TorqueLink(action!.$1, onTap: action!.$2),
    ],
  );
}

class _VehicleRow extends StatelessWidget {
  const _VehicleRow({
    required this.row,
    required this.index,
    required this.divider,
    this.onTap,
  });

  final ProfileVehicleRow row;
  final int index;
  final bool divider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      padding: const EdgeInsets.symmetric(vertical: 10),
      decoration: BoxDecoration(
        border: divider
            ? Border(bottom: BorderSide(color: TorqueColors.divider))
            : null,
      ),
      child: Row(
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: index.isEven
                  ? TorqueColors.accent200
                  : TorqueColors.accent2_300,
              shape: BoxShape.circle,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  row.title,
                  style: TorqueText.body(
                    14,
                    weight: FontWeight.w700,
                    height: 1.3,
                  ),
                ),
                Text(
                  row.subtitle,
                  style: TorqueText.body(
                    12,
                    color: TorqueColors.neutral700,
                    height: 1.3,
                  ),
                ),
              ],
            ),
          ),
          TorqueTag(row.tag, kind: TorqueTagKind.accent2),
        ],
      ),
    ),
  );
}

class _SettingRow extends StatelessWidget {
  const _SettingRow({
    required this.label,
    required this.trailing,
    this.divider = false,
    this.onTap,
  });

  final String label;
  final Widget trailing;
  final bool divider;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      constraints: const BoxConstraints(minHeight: 52),
      decoration: BoxDecoration(
        border: divider
            ? Border(bottom: BorderSide(color: TorqueColors.divider))
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TorqueText.body(14, weight: FontWeight.w600, height: 1.3),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Align(alignment: Alignment.centerRight, child: trailing),
          ),
        ],
      ),
    ),
  );
}

class _NoProfile extends StatelessWidget {
  const _NoProfile();

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(TorqueSpace.screenX),
      child: Text(
        'No profile yet. It is created when you add your first vehicle.',
        style: TorqueText.body(15, color: TorqueColors.neutral800),
        textAlign: TextAlign.center,
      ),
    ),
  );
}
