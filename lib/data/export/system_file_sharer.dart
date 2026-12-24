import 'dart:developer' as developer;
import 'dart:typed_data';
import 'dart:ui' show Rect;

import 'package:share_plus/share_plus.dart';

import '../../domain/file_sharer.dart';

class SystemFileSharer implements FileSharer {
  const SystemFileSharer();

  @override
  Future<bool> share(Uint8List bytes, {required String name, required String mimeType, Rect? origin}) async {
    try {
      final result = await SharePlus.instance.share(ShareParams(
        files: [XFile.fromData(bytes, mimeType: mimeType)],
        fileNameOverrides: [name],
        sharePositionOrigin: origin,
      ));
      return result.status != ShareResultStatus.unavailable;
    } catch (e, st) {
      developer.log('Share failed', name: 'torque.export', error: e, stackTrace: st);
      return false;
    }
  }
}
