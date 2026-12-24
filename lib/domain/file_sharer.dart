import 'dart:typed_data';
import 'dart:ui' show Rect;

/// Hands a generated file to the system share sheet.
abstract interface class FileSharer {
  /// False if sharing is not possible here. [origin] anchors the sheet on
  /// tablets. Never throws.
  Future<bool> share(Uint8List bytes, {required String name, required String mimeType, Rect? origin});
}
