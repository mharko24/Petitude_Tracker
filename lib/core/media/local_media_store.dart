import 'dart:io';

import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class LocalMediaStore {
  const LocalMediaStore();

  Future<String> saveImage(String sourcePath, {required String prefix}) async {
    return _copyFile(sourcePath, 'images', prefix, '.jpg');
  }

  Future<String> saveAudio(String sourcePath, {required String prefix}) async {
    return _copyFile(sourcePath, 'audio', prefix, '.m4a');
  }

  Future<void> delete(String path) async {
    final file = File(path);
    if (await file.exists()) {
      await file.delete();
    }
  }

  bool isLocalPath(String value) => !value.contains('://');

  Future<String> _copyFile(
    String sourcePath,
    String folder,
    String prefix,
    String fallbackExtension,
  ) async {
    final source = File(sourcePath);
    if (!await source.exists()) {
      throw FileSystemException('Media file not found', sourcePath);
    }
    final directory = await getApplicationDocumentsDirectory();
    final mediaDirectory = Directory(p.join(directory.path, 'pettitude_media', folder));
    if (!await mediaDirectory.exists()) {
      await mediaDirectory.create(recursive: true);
    }
    var extension = p.extension(sourcePath).toLowerCase();
    if (extension.isEmpty || extension.length > 8) {
      extension = fallbackExtension;
    }
    final safePrefix = prefix.replaceAll(RegExp(r'[^a-zA-Z0-9_-]'), '_');
    final fileName = '${safePrefix}_${DateTime.now().microsecondsSinceEpoch}$extension';
    final target = p.join(mediaDirectory.path, fileName);
    await source.copy(target);
    return target;
  }
}
