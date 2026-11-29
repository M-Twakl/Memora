/// Status of an uploaded item in the upload files workflow.
enum UploadFileStatus {
  uploading,
  completed,
  rejected,
}

/// Represents an item in the Upload Files workflow matching Figma Frames
/// 91:3103 (Empty), 91:2849 (Uploading & Success), and 91:3051 (Rejected).
class UploadedFileItem {
  final String id;
  final String name;
  final String? path;
  final int? sizeBytes;
  final UploadFileStatus status;
  final double progress; // 0.0 to 1.0 for uploading
  final String? errorMessage;
  final String? recoveryActionLabel; // e.g. "Replace file" or "Retry · Replace"

  const UploadedFileItem({
    required this.id,
    required this.name,
    this.path,
    this.sizeBytes,
    required this.status,
    this.progress = 1.0,
    this.errorMessage,
    this.recoveryActionLabel,
  });

  UploadedFileItem copyWith({
    String? id,
    String? name,
    String? path,
    int? sizeBytes,
    UploadFileStatus? status,
    double? progress,
    String? errorMessage,
    String? recoveryActionLabel,
  }) {
    return UploadedFileItem(
      id: id ?? this.id,
      name: name ?? this.name,
      path: path ?? this.path,
      sizeBytes: sizeBytes ?? this.sizeBytes,
      status: status ?? this.status,
      progress: progress ?? this.progress,
      errorMessage: errorMessage ?? this.errorMessage,
      recoveryActionLabel: recoveryActionLabel ?? this.recoveryActionLabel,
    );
  }
}
