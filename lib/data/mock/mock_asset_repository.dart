import '../models/asset_model.dart';
import '../repositories/asset_repository.dart';

/// Mock implementation of [AssetRepository] for offline development.
class MockAssetRepository implements AssetRepository {
  static final List<AssetModel> _assets = [
    // ── Official Documents ─ HIGH ────────────────────────────────────
    AssetModel(
      id: '1',
      name: 'صك إلكتروني',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 2),
      fileInfo: const AssetFileInfo(
        fileName: 'doc1.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),
    AssetModel(
      id: '2',
      name: 'وكالة شرعية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 4, 15),
      fileInfo: const AssetFileInfo(
        fileName: 'doc2.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '3',
      name: 'عقد إيجار',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 3, 10),
      fileInfo: const AssetFileInfo(
        fileName: 'doc3.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),
    AssetModel(
      id: '4',
      name: 'رخصة تجارية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Khalid',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 2, 20),
      fileInfo: const AssetFileInfo(
        fileName: 'doc4.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),
    AssetModel(
      id: '5',
      name: 'سند ملكية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Fatima',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 1, 5),
      fileInfo: const AssetFileInfo(
        fileName: 'doc1.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),

    // ── Official Documents ─ MEDIUM ──────────────────────────────────
    AssetModel(
      id: '6',
      name: 'شهادة ميلاد',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 4, 1),
      fileInfo: const AssetFileInfo(
        fileName: 'doc2.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '7',
      name: 'بطاقة هوية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 3, 28),
      fileInfo: const AssetFileInfo(
        fileName: 'doc3.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),
    AssetModel(
      id: '8',
      name: 'جواز سفر',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 2, 15),
      fileInfo: const AssetFileInfo(
        fileName: 'doc4.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),

    // ── Official Documents ─ LOW ─────────────────────────────────────
    AssetModel(
      id: '9',
      name: 'فاتورة',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 1, 20),
      fileInfo: const AssetFileInfo(
        fileName: 'doc1.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),
    AssetModel(
      id: '10',
      name: 'إيصال',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 1, 10),
      fileInfo: const AssetFileInfo(
        fileName: 'doc2.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '11',
      name: 'كشف حساب',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Fatima',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2025, 12, 25),
      fileInfo: const AssetFileInfo(
        fileName: 'doc3.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),

    // ── Photos ───────────────────────────────────────────────────────
    AssetModel(
      id: '12',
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
      id: '13',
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
      id: '14',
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

    // ── Videos ───────────────────────────────────────────────────────
    AssetModel(
      id: '15',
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
      id: '16',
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
      id: '17',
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

    // ── Personal Debts ───────────────────────────────────────────────
    AssetModel(
      id: '18',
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
      id: '19',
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
