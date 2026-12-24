import 'dart:convert';
import 'dart:developer' as developer;

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/export/history_pdf.dart';
import '../../data/repositories/repositories.dart';
import '../../domain/file_sharer.dart';
import '../../domain/history_export.dart';
import '../../domain/units.dart';
import '../../state/user_cubit.dart';
import '../../theme/torque_theme.dart';
import '../../theme/tokens.dart';
import '../../widgets/torque_button.dart';

enum ExportFormat { pdf, csv }

Future<void> showExportHistory(BuildContext context) => showModalBottomSheet<void>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  backgroundColor: TorqueColors.bg,
  shape: const RoundedRectangleBorder(
    borderRadius: BorderRadius.vertical(top: Radius.circular(TorqueRadius.hero)),
  ),
  builder: (_) => const ExportSheet(),
);

/// Every vehicle's service log as one PDF or CSV file, made on the device and
/// handed to the share sheet.
class ExportSheet extends StatefulWidget {
  const ExportSheet({super.key, this.now = DateTime.now});

  final DateTime Function() now;

  @override
  State<ExportSheet> createState() => _ExportSheetState();
}

class _ExportSheetState extends State<ExportSheet> {
  bool _busy = false;
  String? _message;

  Future<void> _export(ExportFormat format) async {
    final repos = context.read<Repositories>();
    final sharer = context.read<FileSharer>();
    final units = Units(context.read<UserCubit>().state.unitSystem);
    final box = context.findRenderObject() as RenderBox?;
    final origin = box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    setState(() {
      _busy = true;
      _message = null;
    });

    String? message;
    var shared = false;
    try {
      final items = await repos.services.watchAllItems().first;
      final histories = <VehicleHistory>[];
      for (final v in await repos.vehicles.watchAll().first) {
        final log = await repos.services.watchLog(v.id).first;
        if (log.isNotEmpty) histories.add(buildHistory(v, log, items));
      }
      if (histories.isEmpty) {
        message = 'No services logged yet, so there is nothing to export.';
      } else {
        final today = widget.now();
        final bytes = switch (format) {
          ExportFormat.pdf => await historyPdf(histories, units, today: today),
          ExportFormat.csv => utf8.encode(historyCsv(histories, units)),
        };
        shared = await sharer.share(
          bytes,
          name: 'service-history-${isoDate(today)}.${format.name}',
          mimeType: format == ExportFormat.pdf ? 'application/pdf' : 'text/csv',
          origin: origin,
        );
        if (!shared) message = 'This device couldn’t share the file.';
      }
    } catch (e, st) {
      developer.log('Export failed', name: 'torque.export', error: e, stackTrace: st);
      message = 'The export failed. Try again.';
    }

    if (!mounted) return;
    if (shared) {
      Navigator.of(context).pop();
      return;
    }
    setState(() {
      _busy = false;
      _message = message;
    });
  }

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(TorqueSpace.screenX),
    child: Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Text('Export service history', style: TorqueText.heading(26)),
        const SizedBox(height: 8),
        Text(
          'Every vehicle’s log, including VINs, costs and notes.',
          style: TorqueText.body(13, color: TorqueColors.neutral700),
        ),
        const SizedBox(height: 16),
        TorqueButton(
          label: 'PDF document',
          height: 50,
          expand: true,
          onPressed: _busy ? null : () => _export(ExportFormat.pdf),
        ),
        const SizedBox(height: 8),
        TorqueButton(
          label: 'CSV spreadsheet',
          kind: TorqueButtonKind.secondary,
          height: 50,
          expand: true,
          onPressed: _busy ? null : () => _export(ExportFormat.csv),
        ),
        if (_message != null)
          Padding(
            padding: const EdgeInsets.only(top: 12),
            child: Semantics(
              liveRegion: true,
              child: Text(_message!, style: TorqueText.body(13, weight: FontWeight.w600)),
            ),
          ),
      ],
    ),
  );
}
