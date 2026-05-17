/// Data model for a digital asset.
///
/// Represents documents, photos, and videos stored in the system.
/// Includes [fromJson] / [toJson] for backend integration.

enum AssetCategory { officialDocument, photo, video, personalDept }

enum AssetClassification { high, medium, low }

enum AssetAction { deletion, transferToBeneficiary }

class AssetFileInfo {
  final String fileName;
  final String fileExtension;
  final int fileSizeBytes;
  final String? fileUrl;
  final String? previewUrl;
  final bool isDownloaded;

  const AssetFileInfo({
    required this.fileName,
    required this.fileExtension,
    required this.fileSizeBytes,
    this.fileUrl,
    this.previewUrl,
    this.isDownloaded = false,
  });

  String get fileSizeFormatted {
    if (fileSizeBytes < 1024) return '$fileSizeBytes B';
    if (fileSizeBytes < 1024 * 1024) {
      return '${(fileSizeBytes / 1024).toStringAsFixed(0)} KB';
    }
    return '${(fileSizeBytes / (1024 * 1024)).toStringAsFixed(1)} MB';
  }

  factory AssetFileInfo.fromJson(Map<String, dynamic> json) {
    return AssetFileInfo(
      fileName: json['file_name'] as String? ?? '',
      fileExtension: json['file_extension'] as String? ?? '',
      fileSizeBytes: json['file_size_bytes'] as int? ?? 0,
      fileUrl: json['file_url'] as String?,
      previewUrl: json['preview_url'] as String?,
      isDownloaded: json['is_downloaded'] as bool? ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'file_name': fileName,
      'file_extension': fileExtension,
      'file_size_bytes': fileSizeBytes,
      if (fileUrl != null) 'file_url': fileUrl,
      if (previewUrl != null) 'preview_url': previewUrl,
      'is_downloaded': isDownloaded,
    };
  }
}

class AssetModel {
  final String? id;
  final String name;
  final String? description;
  final String? debtType;
  final AssetCategory category;
  final AssetClassification? classification;
  final AssetAction action;
  final String? assignedBeneficiary;
  final String? senderName;
  final DateTime? lastEdited;
  final AssetFileInfo? fileInfo;

  const AssetModel({
    this.id,
    required this.name,
    this.description,
    this.debtType,
    required this.category,
    this.classification,
    required this.action,
    this.assignedBeneficiary,
    this.senderName,
    this.lastEdited,
    this.fileInfo,
  });

  String get categoryLabel {
    switch (category) {
      case AssetCategory.officialDocument:
        return 'OFFICIAL DOCUMENT';
      case AssetCategory.photo:
        return 'PHOTO';
      case AssetCategory.video:
        return 'VIDEO';
      case AssetCategory.personalDept:
        return 'PERSONAL DEPTS';
    }
  }

  String get classificationLabel {
    switch (classification) {
      case AssetClassification.high:
        return 'HIGH';
      case AssetClassification.medium:
        return 'MEDIUM';
      case AssetClassification.low:
        return 'LOW';
      default:
        return '';
    }
  }

  String get actionLabel {
    switch (action) {
      case AssetAction.deletion:
        return 'Deletion';
      case AssetAction.transferToBeneficiary:
        return assignedBeneficiary != null
            ? 'Transfer to "$assignedBeneficiary"'
            : 'Transfer to beneficiary';
    }
  }

  factory AssetModel.fromJson(Map<String, dynamic> json) {
    return AssetModel(
      id: json['id'] as String?,
      name: json['name'] as String? ?? '',
      description: json['description'] as String?,
      debtType: json['debt_type'] as String?,
      category: _categoryFromString(json['category'] as String?),
      classification:
          _classificationFromString(json['classification'] as String?),
      action: _actionFromString(json['action'] as String?),
      assignedBeneficiary: json['assigned_beneficiary'] as String?,
      senderName: json['sender_name'] as String?,
      lastEdited: json['last_edited'] != null
          ? DateTime.tryParse(json['last_edited'] as String)
          : null,
      fileInfo: json['file_info'] != null
          ? AssetFileInfo.fromJson(json['file_info'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      if (id != null) 'id': id,
      'name': name,
      if (description != null) 'description': description,
      if (debtType != null) 'debt_type': debtType,
      'category': category.name,
      'classification': classification?.name,
      'action': action.name,
      if (assignedBeneficiary != null)
        'assigned_beneficiary': assignedBeneficiary,
      if (senderName != null) 'sender_name': senderName,
      if (lastEdited != null) 'last_edited': lastEdited!.toIso8601String(),
      if (fileInfo != null) 'file_info': fileInfo!.toJson(),
    };
  }

  AssetModel copyWith({
    String? id,
    String? name,
    String? description,
    String? debtType,
    AssetCategory? category,
    AssetClassification? classification,
    AssetAction? action,
    String? assignedBeneficiary,
    String? senderName,
    DateTime? lastEdited,
    AssetFileInfo? fileInfo,
  }) {
    return AssetModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      debtType: debtType ?? this.debtType,
      category: category ?? this.category,
      classification: classification ?? this.classification,
      action: action ?? this.action,
      assignedBeneficiary: assignedBeneficiary ?? this.assignedBeneficiary,
      senderName: senderName ?? this.senderName,
      lastEdited: lastEdited ?? this.lastEdited,
      fileInfo: fileInfo ?? this.fileInfo,
    );
  }

  static AssetCategory _categoryFromString(String? value) {
    switch (value) {
      case 'officialDocument':
        return AssetCategory.officialDocument;
      case 'photo':
        return AssetCategory.photo;
      case 'video':
        return AssetCategory.video;
      default:
        return AssetCategory.officialDocument;
    }
  }

  static AssetClassification? _classificationFromString(String? value) {
    switch (value) {
      case 'high':
        return AssetClassification.high;
      case 'medium':
        return AssetClassification.medium;
      case 'low':
        return AssetClassification.low;
      default:
        return null;
    }
  }

  static AssetAction _actionFromString(String? value) {
    switch (value) {
      case 'deletion':
        return AssetAction.deletion;
      case 'transferToBeneficiary':
        return AssetAction.transferToBeneficiary;
      default:
        return AssetAction.deletion;
    }
  }
}
