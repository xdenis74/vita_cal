import 'dart:ui' as ui;
import 'package:flutter/widgets.dart';
import 'package:flutter/rendering.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'dart:io';

enum ShareCardTheme { darkCrownBlue, light, minimal }
enum ShareCardFormat { story, square } // 1080x1920 or 1080x1080

class ShareCardService {
  /// Capture a widget to PNG and share
  static Future<void> captureAndShare(
    GlobalKey repaintKey, {
    ShareCardFormat format = ShareCardFormat.square,
  }) async {
    try {
      final boundary = repaintKey.currentContext?.findRenderObject()
          as RenderRepaintBoundary?;
      if (boundary == null) return;

      final image = await boundary.toImage(pixelRatio: 3.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;

      final bytes = byteData.buffer.asUint8List();
      final tempDir = await getTemporaryDirectory();
      final file = File(
          '${tempDir.path}/calora_share_${DateTime.now().millisecondsSinceEpoch}.png');
      await file.writeAsBytes(bytes);

      await Share.shareXFiles(
        [XFile(file.path)],
        text: 'Powered by Calora AI',
      );

      // Clean up temp file after sharing
      Future.delayed(const Duration(seconds: 30), () {
        if (file.existsSync()) file.deleteSync();
      });
    } catch (_) {}
  }
}
