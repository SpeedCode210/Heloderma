import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

class PickedAttachment {
  final String tempPath;
  final String name;
  final int size;
  final String? mimeType;

  const PickedAttachment({
    required this.tempPath,
    required this.name,
    required this.size,
    this.mimeType,
  });
}

class StoredFile {
  final String relativePath;
  final String fileName;
  final String? mimeType;
  final int size;

  const StoredFile({
    required this.relativePath,
    required this.fileName,
    required this.mimeType,
    required this.size,
  });
}

String formatFileSize(int? bytes) {
  if (bytes == null) return '';
  if (bytes < 1024) return '$bytes B';
  if (bytes < 1024 * 1024) return '${(bytes / 1024).toStringAsFixed(0)} KB';
  return '${(bytes / (1024 * 1024)).toStringAsFixed(1)} MB';
}

String? mimeFromName(String name) {
  switch (p.extension(name).toLowerCase()) {
    case '.pdf':
      return 'application/pdf';
    default:
      return null;
  }
}

class FileStorageService {
  FileStorageService._();
  static final FileStorageService instance = FileStorageService._();

  static const _folder = 'documents';
  static const allowedExtensions = ['pdf'];

  Future<PickedAttachment?> pickFile() async {
    final result = await FilePicker.pickFiles(
      type: FileType.custom,
      allowedExtensions: allowedExtensions,
    );
    final file = result.firstOrNull;
    if (file == null || file.path == null) return null;

    final fileLength = await file.length();

    return PickedAttachment(
      tempPath: file.path!,
      name: file.name,
      size: fileLength ?? 0,
      mimeType: mimeFromName(file.name),
    );
  }

  Future<Directory> _root() async {
    final base = await getApplicationDocumentsDirectory();
    final dir = Directory(p.join(base.path, _folder));
    if (!await dir.exists()) await dir.create(recursive: true);
    return dir;
  }

  Future<StoredFile> save(PickedAttachment source) async {
    final dir = await _root();

    final safeName = source.name.replaceAll(RegExp(r'[^\w.\-]'), '_');
    final storedName = '${DateTime.now().millisecondsSinceEpoch}_$safeName';
    final copy = await File(source.tempPath).copy(p.join(dir.path, storedName));

    return StoredFile(
      relativePath: '$_folder/$storedName',
      fileName: source.name,
      mimeType: source.mimeType,
      size: await copy.length(),
    );
  }

  Future<File> resolve(String relativePath) async {
    final base = await getApplicationDocumentsDirectory();
    return File(p.join(base.path, relativePath));
  }

  Future<void> delete(String relativePath) async {
    final file = await resolve(relativePath);
    if (await file.exists()) await file.delete();
  }
}