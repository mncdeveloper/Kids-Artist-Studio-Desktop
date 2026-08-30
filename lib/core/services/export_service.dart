import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gal/gal.dart';
import 'package:path_provider/path_provider.dart';
import 'package:share_plus/share_plus.dart';
import 'package:file_selector/file_selector.dart';

import '../errors/failure.dart';

/// Service for exporting and sharing artwork (Release 1).
class ExportService {
  const ExportService();

  /// Captures a widget (must be wrapped in [RepaintBoundary] with [key]) 
  /// and returns PNG bytes.
  Future<Uint8List?> capturePng(GlobalKey key) async {
    try {
      final boundary = key.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return null;

      // Quality setting (2.0 is high-quality without excessive memory)
      final image = await boundary.toImage(pixelRatio: 2.0);
      final byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      return byteData?.buffer.asUint8List();
    } catch (e) {
      debugPrint('ExportService: capturePng error: $e');
      return null;
    }
  }

  /// Saves the image bytes to the device gallery (Android/iOS) or via Save As (Windows).
  Future<void> saveToGallery(Uint8List bytes, {required String name}) async {
    try {
      // Ensure name has the requested .jpg extension
      final nameWithExt = name.endsWith('.jpg') ? name : '$name.jpg';

      if (!kIsWeb && Platform.isWindows) {
        // Windows Desktop: Use file picker for "Save As" (Phase 1)
        const typeGroup = XTypeGroup(
          label: 'JPEG Image',
          extensions: <String>['jpg', 'jpeg'],
        );
        
        final path = await getSaveLocation(
          suggestedName: nameWithExt,
          acceptedTypeGroups: <XTypeGroup>[typeGroup],
        );

        if (path == null) {
          // Operation canceled by user
          return;
        }

        final File file = File(path.path);
        await file.writeAsBytes(bytes);
      } else {
        // Android/iOS: Use gal for gallery saving (Unchanged)
        // gal plugin handles platform-specific storage permissions and paths
        await Gal.putImageBytes(bytes, name: nameWithExt);
      }
    } catch (e) {
      throw ExportFailure(message: 'Could not save image: $e');
    }
  }

  /// Shares the image bytes via the native system share sheet.
  Future<void> shareImage(Uint8List bytes, {required String filename}) async {
    try {
      final tempDir = await getTemporaryDirectory();
      // Ensure filename has extension for sharing (Requirement 4)
      final nameWithExt = filename.endsWith('.jpg') ? filename : '$filename.jpg';
      final file = File('${tempDir.path}/$nameWithExt');
      await file.writeAsBytes(bytes);
      
      await Share.shareXFiles(
        [XFile(file.path)], 
        subject: 'My Artwork from Kids Artist Studio',
        text: 'Check out what I created in Kids Artist Studio!',
      );
    } catch (e) {
      throw ExportFailure(message: 'Could not share image: $e');
    }
  }

  /// Generates a unique, collision-safe base filename (without extension).
  String generateFilename({String prefix = 'KidsArtistStudio_Artwork'}) {
    final timestamp = DateTime.now().millisecondsSinceEpoch;
    return '${prefix}_$timestamp';
  }
}

/// Provider for [ExportService].
final exportServiceProvider = Provider<ExportService>((ref) => const ExportService());
