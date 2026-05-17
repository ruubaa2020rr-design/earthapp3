// lib/screens/assets/category_assets_screen.dart
import 'dart:ui';
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_app_bar.dart';
import '../../data/models/asset_model.dart';
import '../../data/mock/mock_asset_repository.dart';
import '../../services/session_manager.dart';
import '../../data/models/user_model.dart';

/// Displays assets filtered by category.
///
/// For Official Documents: grouped by classification (HIGH / MEDIUM / LOW)
/// with collapsible sections.
/// For Photos / Videos: flat grid, no classification.
class CategoryAssetsScreen extends StatefulWidget {
  final AssetCategory? category;

  const CategoryAssetsScreen({Key? key, this.category}) : super(key: key);

  @override
  State<CategoryAssetsScreen> createState() => _CategoryAssetsScreenState();
}

class _CategoryAssetsScreenState extends State<CategoryAssetsScreen> {
  final _repo = MockAssetRepository();
  List<AssetModel> _assets = [];
  bool _isLoading = true;
  bool _isClassificationEnabled = true;

  @override
  void initState() {
    super.initState();
    _loadAssets();
    WidgetsBinding.instance?.addPostFrameCallback((_) {
      _checkAndShowClassificationDialog();
    });
  }

  void _checkAndShowClassificationDialog() {
    final isNormalUser =
        SessionManager.instance.currentUser?.accountType == AccountType.normal;
    if (isNormalUser && widget.category == AssetCategory.officialDocument) {
      showDialog(
        context: context,
        barrierDismissible: false,
        barrierColor: Colors.black.withOpacity(0.3),
        builder: (ctx) => _buildClassificationDialog(ctx),
      );
    }
  }

  Widget _buildClassificationDialog(BuildContext context) {
    return BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
      child: Dialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
        backgroundColor: AppColors.cardBackground,
        elevation: 0,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(24, 32, 24, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const Text(
                'Smart Document Classification',
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                  color: AppColors.textPrimary,
                ),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              const Text(
                'When you upload a document, our system automatically reads and sorts it into the right category (e.g. will, property deed, ID). This saves you time and keeps your files organized.',
                style: TextStyle(
                  fontSize: 13,
                  color: AppColors.textSecondary,
                  height: 1.5,
                ),
                textAlign: TextAlign.left,
              ),
              const SizedBox(height: 32),
              Row(
                children: [
                  Expanded(
                    flex: 4,
                    child: TextButton(
                      onPressed: () {
                        Navigator.pop(context);
                        setState(() => _isClassificationEnabled = false);
                      },
                      style: TextButton.styleFrom(
                        backgroundColor: Colors.grey[300],
                        //foregroundColor: AppColors.textSecondary,

                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text('Not now',
                          style: TextStyle(
                              fontWeight: FontWeight.w700, fontSize: 12)),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 6,
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context);
                        // _isClassificationEnabled is default true, so we just pop or keep true explicitly
                        setState(() => _isClassificationEnabled = true);
                      },
                      style: ElevatedButton.styleFrom(
                        //backgroundColor: AppColors.primaryBlue,
                        //foregroundColor: Colors.white,
                        backgroundColor: AppColors.primaryBlue,
                        foregroundColor: Colors.white,
                        elevation: 0,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(24),
                        ),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                      ),
                      child: const Text(
                        'Enable Auto-Classification',
                        style: TextStyle(
                            fontWeight: FontWeight.bold, fontSize: 12),
                        textAlign: TextAlign.center,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _loadAssets() async {
    final assets = widget.category == null
        ? await _repo.getAssets()
        : await _repo.getAssetsByCategory(widget.category!);
    if (!mounted) return;
    setState(() {
      _assets = assets;
      _isLoading = false;
    });
  }

  String get _title {
    if (widget.category == null) return 'All Assets';
    switch (widget.category!) {
      case AssetCategory.officialDocument:
        return 'Official Documents';
      case AssetCategory.photo:
        return 'Photos';
      case AssetCategory.video:
        return 'Videos';
      case AssetCategory.personalDept:
        return 'personal depts';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: _title),
      body: _isLoading
          ? const Center(child: CircularProgressIndicator())
          : widget.category == AssetCategory.officialDocument &&
                  _isClassificationEnabled
              ? _buildClassifiedView()
              : _buildFlatGrid(),
    );
  }

  /// Official documents: grouped by HIGH / MEDIUM / LOW
  Widget _buildClassifiedView() {
    final highAssets = _assets
        .where((a) => a.classification == AssetClassification.high)
        .toList();
    final medAssets = _assets
        .where((a) => a.classification == AssetClassification.medium)
        .toList();
    final lowAssets = _assets
        .where((a) => a.classification == AssetClassification.low)
        .toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.all(20),
      child: Column(
        children: [
          _buildClassificationSection('HIGH', highAssets, Colors.red),
          const SizedBox(height: 16),
          _buildClassificationSection('MEDIUM', medAssets, Colors.yellow),
          const SizedBox(height: 16),
          _buildClassificationSection('LOW', lowAssets, Colors.green),
        ],
      ),
    );
  }

  Widget _buildClassificationSection(
      String label, List<AssetModel> assets, Color textColor) {
    return Theme(
      data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
      child: ExpansionTile(
        initiallyExpanded: true,
        tilePadding: EdgeInsets.zero,
        title: Text(
          label,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: textColor ?? AppColors.textPrimary,
          ),
        ),
        children: [
          _buildAssetGrid(assets),
        ],
      ),
    );
  }

  Widget _buildAssetGrid(List<AssetModel> assets) {
    if (assets.isEmpty) {
      return const Padding(
        padding: EdgeInsets.all(20),
        child: Text('No assets', style: TextStyle(color: AppColors.textHint)),
      );
    }

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 3,
        crossAxisSpacing: 12,
        mainAxisSpacing: 12,
        childAspectRatio: 0.75,
      ),
      itemCount: assets.length,
      itemBuilder: (context, index) => _buildFileCard(assets[index]),
    );
  }

  /// Flat grid for photos / videos
  Widget _buildFlatGrid() {
    if (_assets.isEmpty) {
      return const Center(
        child: Text('No assets', style: TextStyle(color: AppColors.textHint)),
      );
    }

    return Padding(
      padding: const EdgeInsets.all(20),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 3,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          childAspectRatio: 0.75,
        ),
        itemCount: _assets.length,
        itemBuilder: (context, index) => _buildFileCard(_assets[index]),
      ),
    );
  }

  Widget _buildFileCard(AssetModel asset) {
    final fileInfo = asset.fileInfo;
    IconData typeIcon;
    Color typeColor;

    if (asset.category == AssetCategory.personalDept) {
      typeIcon = Icons.description_outlined;
      typeColor = AppColors.primaryBlue;
    } else {
      switch (fileInfo?.fileExtension ?? '') {
        case 'pdf':
          typeIcon = Icons.picture_as_pdf;
          typeColor = Colors.red;
          break;
        case 'png':
        case 'jpg':
        case 'jpeg':
          typeIcon = Icons.image;
          typeColor = AppColors.primaryBlue;
          break;
        case 'mp4':
        case 'mov':
          typeIcon = Icons.videocam;
          typeColor = AppColors.greenMid;
          break;
        default:
          typeIcon = Icons.insert_drive_file;
          typeColor = AppColors.textHint;
      }
    }

    final isBeneficiary = SessionManager.instance.currentUser?.accountType ==
        AccountType.beneficiary;

    return GestureDetector(
      onTap: () {
        if (asset.category == AssetCategory.personalDept) {
          Navigator.pushNamed(context, AppRouter.assetViewer, arguments: asset);
        } else {
          Navigator.pushNamed(
            context,
            isBeneficiary ? AppRouter.assetViewer : AppRouter.assetDetail,
            arguments: asset,
          );
        }
      },
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // File type icon
            Stack(
              alignment: Alignment.center,
              children: [
                Icon(typeIcon, size: 48, color: Colors.grey[300]),
                Positioned(
                  bottom: 0,
                  left: 8,
                  child: Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: typeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      (fileInfo?.fileExtension ?? '').toUpperCase(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 8,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            // File name
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4),
              child: Text(
                asset.name, //?? fileInfo?.fileName,
                textAlign: TextAlign.center,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontSize: 11,
                  color: AppColors.textPrimary,
                ),
              ),
            ),
            // File size
            if (fileInfo != null)
              Text(
                '${fileInfo.fileSizeFormatted} of ${fileInfo.fileSizeFormatted} •',
                style: const TextStyle(
                  fontSize: 9,
                  color: AppColors.textHint,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
