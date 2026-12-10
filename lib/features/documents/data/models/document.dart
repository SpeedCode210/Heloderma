import '../../../../core/services/file_storage_service.dart';

class Document {
  final int? id;
  final int? conditionId;
  final int? visitId;
  final String title;
  final DateTime? documentDate;
  final String? notes;
  final String fileName;

  final String filePath;
  final String? mimeType;
  final int? fileSize;
  final DateTime createdAt;

  const Document({
    this.id,
    this.conditionId,
    this.visitId,
    required this.title,
    this.documentDate,
    this.notes,
    required this.fileName,
    required this.filePath,
    this.mimeType,
    this.fileSize,
    required this.createdAt,
  });

  factory Document.fromMap(Map<String, dynamic> map) {
    return Document(
      id: map['id'] as int?,
      conditionId: map['condition_id'] as int?,
      visitId: map['visit_id'] as int?,
      title: map['title'] as String,
      documentDate: map['document_date'] == null
          ? null
          : DateTime.parse(map['document_date'] as String),
      notes: map['notes'] as String?,
      fileName: map['file_name'] as String,
      filePath: map['file_path'] as String,
      mimeType: map['mime_type'] as String?,
      fileSize: map['file_size'] as int?,
      createdAt: DateTime.parse(map['created_at'] as String),
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'condition_id': conditionId,
      'visit_id': visitId,
      'title': title,
      'document_date': documentDate?.toIso8601String(),
      'notes': notes,
      'file_name': fileName,
      'file_path': filePath,
      'mime_type': mimeType,
      'file_size': fileSize,
      'created_at': createdAt.toIso8601String(),
    };
  }

  bool get isPdf => mimeType == 'application/pdf';
  String get sizeLabel => formatFileSize(fileSize);
}
