import '../models/asset_model.dart';
import '../repositories/asset_repository.dart';

/// Mock implementation of [AssetRepository] for offline development.
class MockAssetRepository implements AssetRepository {
  static final List<AssetModel> _assets = [
    // ── Official Documents ─ HIGH ────────────────────────────────────
    AssetModel(
      id: '1',
      name: 'حصر الورثة',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 18),
      fileInfo: const AssetFileInfo(
        fileName: 'حصر_الورثة.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),
    AssetModel(
      id: '2',
      name: 'تقسيم التركة',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 17),
      fileInfo: const AssetFileInfo(
        fileName: 'تقسيم_التركة.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '3',
      name: 'شهادة وفاة',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Khalid',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 16),
      fileInfo: const AssetFileInfo(
        fileName: 'شهادة_وفاة.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),
    AssetModel(
      id: '4',
      name: 'إقرار مديونية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Fatima',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 15),
      fileInfo: const AssetFileInfo(
        fileName: 'إقرار_مديونية.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),
    AssetModel(
      id: '5',
      name: 'وثيقة وصية',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.high,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Sara',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 14),
      fileInfo: const AssetFileInfo(
        fileName: 'وثيقة_وصية.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),

    // ── Official Documents ─ MEDIUM ──────────────────────────────────
    AssetModel(
      id: '6',
      name: 'عقد شراكة',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Ahmed',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 13),
      fileInfo: const AssetFileInfo(
        fileName: 'عقد_شراكة.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '7',
      name: 'رقم الهوية الوطنيه',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Khalid',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 12),
      fileInfo: const AssetFileInfo(
        fileName: 'رقم_الهوية_الوطنيه.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
      ),
    ),
    AssetModel(
      id: '8',
      name: 'رقم الآيبان',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.medium,
      action: AssetAction.transferToBeneficiary,
      assignedBeneficiary: 'Fatima',
      senderName: 'Sundus Ahmed',
      lastEdited: DateTime(2026, 5, 11),
      fileInfo: const AssetFileInfo(
        fileName: 'رقم_الآيبان.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc4.pdf',
      ),
    ),

    // ── Official Documents ─ LOW ─────────────────────────────────────
    AssetModel(
      id: '9',
      name: 'فاتورة كهرباء',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 5, 10),
      fileInfo: const AssetFileInfo(
        fileName: 'فاتورة_كهرباء.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc1.pdf',
      ),
    ),
    AssetModel(
      id: '10',
      name: 'إيصال دفع',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 5, 9),
      fileInfo: const AssetFileInfo(
        fileName: 'إيصال_دفع.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc2.pdf',
      ),
    ),
    AssetModel(
      id: '11',
      name: 'تقرير شهري',
      category: AssetCategory.officialDocument,
      classification: AssetClassification.low,
      action: AssetAction.deletion,
      lastEdited: DateTime(2026, 5, 8),
      fileInfo: const AssetFileInfo(
        fileName: 'تقرير_شهري.pdf',
        fileExtension: 'pdf',
        fileSizeBytes: 96256,
        fileUrl: 'assets/docs/doc3.pdf',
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
