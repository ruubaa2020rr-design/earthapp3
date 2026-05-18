import '../models/asset_model.dart';
import '../repositories/asset_repository.dart';

/// Mock implementation of [AssetRepository] for offline development.
class MockAssetRepository implements AssetRepository {
  static final List<AssetModel> _assets = [
    // ═══════════════════════════════════════════════════════════════════
    // OFFICIAL DOCUMENTS – HIGH (6 items)
    // ═══════════════════════════════════════════════════════════════════
    AssetModel(
      id: '1',
      name: 'تقسيم الإرث',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 18),
      fileInfo: const AssetFileInfo(
        fileName: 'تقسيم_الإرث.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),
    AssetModel(
      id: '2',
      name: 'شهادة وفاة',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 17),
      fileInfo: const AssetFileInfo(
        fileName: 'شهادة_وفاة.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '3',
      name: 'مبلغ مستحق',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Khalid',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 16),
      fileInfo: const AssetFileInfo(
        fileName: 'مبلغ_مستحق.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),
    AssetModel(
      id: '4',
      name: 'سداد دين',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Fatima',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 15),
      fileInfo: const AssetFileInfo(
        fileName: 'سداد_دين.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),
    AssetModel(
      id: '5',
      name: 'إقرار مديونية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 14),
      fileInfo: const AssetFileInfo(
        fileName: 'إقرار_مديونية.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),
    AssetModel(
      id: '6',
      name: 'وصية شرعية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 13),
      fileInfo: const AssetFileInfo(
        fileName: 'وصية_شرعية.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),

    // ═══════════════════════════════════════════════════════════════════
    // OFFICIAL DOCUMENTS – MEDIUM (3 items)
    // ═══════════════════════════════════════════════════════════════════
    AssetModel(
      id: '7',
      name: 'رقم الهوية الوطنية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Khalid',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 12),
      fileInfo: const AssetFileInfo(
        fileName: 'رقم_الهوية_الوطنية.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),
    AssetModel(
      id: '8',
      name: 'رقم السجل المدني',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 5, 11),
      fileInfo: const AssetFileInfo(
        fileName: 'رقم_السجل_المدني.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),
    AssetModel(
      id: '9',
      name: 'حساب بنكي',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Fatima',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 10),
      fileInfo: const AssetFileInfo(
        fileName: 'حساب_بنكي.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),

    // ═══════════════════════════════════════════════════════════════════
    // OFFICIAL DOCUMENTS – LOW (3 items)
    // ═══════════════════════════════════════════════════════════════════
    AssetModel(
      id: '10',
      name: 'فاتورة كهرباء',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 5, 9),
      fileInfo: const AssetFileInfo(
        fileName: 'فاتورة_كهرباء.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '11',
      name: 'إيصال دفع',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 5, 8),
      fileInfo: const AssetFileInfo(
        fileName: 'إيصال_دفع.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),
    AssetModel(
      id: '12',
      name: 'شهادة حضور',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 7),
      fileInfo: const AssetFileInfo(
        fileName: 'شهادة_حضور.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),

    // ═══════════════════════════════════════════════════════════════════
    // PHOTOS (3 items – unchanged)
    // ═══════════════════════════════════════════════════════════════════
    AssetModel(
      id: '13',
      name: 'صورة لـ العائلة',
      category: AssetCategory.photo,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Aryam',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 2),
      fileInfo: const AssetFileInfo(
        fileName: 'fig12.png',
        fileExtension: 'png',
        fileSizeBytes: 99328,
        fileUrl: 'assets/images/fig12.png',
        previewUrl: 'assets/images/fig12.png',
      ),
    ),
    AssetModel(
      id: '14',
      name: 'صورة لـ الذكريات',
      category: AssetCategory.photo,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 4, 20),
      fileInfo: const AssetFileInfo(
        fileName: 'fig13.png',
        fileExtension: 'png',
        fileSizeBytes: 150000,
        fileUrl: 'assets/images/fig13.png',
        previewUrl: 'assets/images/fig13.png',
      ),
    ),
    AssetModel(
      id: '15',
      name: 'صورة لـ المنزل',
      category: AssetCategory.photo,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 3, 15),
      fileInfo: const AssetFileInfo(
        fileName: 'fig14.png',
        fileExtension: 'png',
        fileSizeBytes: 200000,
        fileUrl: 'assets/images/fig14.png',
        previewUrl: 'assets/images/fig14.png',
      ),
    ),

    // ═══════════════════════════════════════════════════════════════════
    // VIDEOS (3 items – unchanged)
    // ═══════════════════════════════════════════════════════════════════
    AssetModel(
      id: '16',
      name: 'فيديو لـ الحفل',
      category: AssetCategory.video,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 4, 10),
      fileInfo: const AssetFileInfo(
        fileName: 'vid1.mp4',
        fileExtension: 'mp4',
        fileSizeBytes: 99328,
        fileUrl: 'assets/videos/vid1.mp4',
      ),
    ),
    AssetModel(
      id: '17',
      name: 'فيديو لـ الرحلة',
      category: AssetCategory.video,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 3, 5),
      fileInfo: const AssetFileInfo(
        fileName: 'vid2.mp4',
        fileExtension: 'mp4',
        fileSizeBytes: 5242880,
        fileUrl: 'assets/videos/vid2.mp4',
      ),
    ),
    AssetModel(
      id: '18',
      name: 'فيديو لـ التخرج',
      category: AssetCategory.video,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Fatima',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 2, 1),
      fileInfo: const AssetFileInfo(
        fileName: 'vid1.mp4',
        fileExtension: 'mp4',
        fileSizeBytes: 8388608,
        fileUrl: 'assets/videos/vid1.mp4',
      ),
    ),

    // ═══════════════════════════════════════════════════════════════════
    // PERSONAL DEBTS (2 items – unchanged)
    // ═══════════════════════════════════════════════════════════════════
    AssetModel(
      id: '19',
      name: 'صيام شهر رمضان الماضي',
      description: 'ثلاثة أيام من رمضان بسبب المرض',
      debtType: 'قضاء صيام',
      category: AssetCategory.personalDept,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 4, 18),
      fileInfo: const AssetFileInfo(
        fileName: 'doc4.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),
    AssetModel(
      id: '20',
      name: 'كفارة يمين',
      description: 'إطعام مساكين بسبب يمين معقودة',
      debtType: 'كفارة حلف',
      category: AssetCategory.personalDept,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 4, 10),
      fileInfo: const AssetFileInfo(
        fileName: 'fig1.png',
        fileExtension: 'png',
        fileSizeBytes: 99328,
        fileUrl: 'assets/images/fig1.png',
        previewUrl: 'assets/images/fig1.png',
      ),
    ),
  ];

  @override
  Future<List<AssetModel>> getAssets() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return List.unmodifiable(_assets);
  }

  @override
  Future<List<AssetModel>> getAssetsByCategory(AssetCategory category) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _assets.where((a) => a.category == category).toList();
  }

  @override
  Future<AssetModel?> getAssetById(String id) async {
    await Future.delayed(const Duration(milliseconds: 200));
    try {
      return _assets.firstWhere((a) => a.id == id);
    } catch (_) {
      return null;
    }
  }

  @override
  Future<List<AssetModel>> searchAssets(String query) async {
    await Future.delayed(const Duration(milliseconds: 300));
    final lowerQuery = query.toLowerCase();
    return _assets.where((a) {
      return a.name.toLowerCase().contains(lowerQuery) ||
          a.categoryLabel.toLowerCase().contains(lowerQuery) ||
          (a.fileInfo?.fileName.toLowerCase().contains(lowerQuery) ?? false);
    }).toList();
  }

  @override
  Future<void> deleteAsset(String id) async {
    await Future.delayed(const Duration(milliseconds: 500));
    _assets.removeWhere((a) => a.id == id);
  }

  @override
  Future<void> updateAsset(AssetModel asset) async {
    await Future.delayed(const Duration(milliseconds: 500));
    final index = _assets.indexWhere((a) => a.id == asset.id);
    if (index != -1) {
      _assets[index] = asset;
    }
  }
}


