// lib/screens/assets/asset_detail_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_app_bar.dart';
import '../../data/models/asset_model.dart';

/// Asset detail screen from Figma.
///
/// Shows: Asset Name, Category, Action, Last Time Edited,
/// file preview card with delete icon, and a "Delete Asset" button.
class AssetDetailScreen extends StatelessWidget {
  final AssetModel asset;

  const AssetDetailScreen({Key? key, required this.asset}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'view Asset'),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Info fields
            _buildInfoField('Asset Name:', asset.name),
            const SizedBox(height: 16),
            _buildInfoField('Category :', asset.categoryLabel),
            const SizedBox(height: 16),
            // Classification field (only for official documents)
            if (asset.category == AssetCategory.officialDocument &&
                asset.classification != null) ...[
              _buildClassificationField(),
              const SizedBox(height: 16),
            ],
            _buildInfoField('Action :', asset.actionLabel),
            const SizedBox(height: 16),
            _buildInfoField(
              'Last Time Edited :',
              asset.lastEdited != null
                  ? '${asset.lastEdited!.day}/${asset.lastEdited!.month}/${asset.lastEdited!.year}'
                  : 'N/A',
            ),
            const SizedBox(height: 32),

            // File preview card
            if (asset.fileInfo != null) _buildFilePreview(context),

            const SizedBox(height: 24),

            // ── View Content button ──
            GestureDetector(
              onTap: () {
                Navigator.pushNamed(
                  context,
                  AppRouter.assetViewer,
                  arguments: asset,
                );
              },
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  color: AppColors.primaryBlue,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text(
                  'View Content',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 12),

            // Delete button
            GestureDetector(
              onTap: () => _showDeleteDialog(context),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(vertical: 14),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: AppColors.divider),
                ),
                child: const Text(
                  'Delete Asset',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppColors.error,
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoField(String label, String value) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.divider),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: '$label ',
              style: const TextStyle(
                color: AppColors.textHint,
                fontSize: 14,
              ),
            ),
            TextSpan(
              text: value,
              style: const TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassificationField() {
    Color classColor;
    switch (asset.classification!) {
      case AssetClassification.high:
        classColor = Colors.red;
        break;
      case AssetClassification.medium:
        classColor = Colors.orange;
        break;
      case AssetClassification.low:
        classColor = Colors.green;
        break;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: AppColors.divider),
      ),
      child: RichText(
        text: TextSpan(
          children: [
            const TextSpan(
              text: 'Classification : ',
              style: TextStyle(
                color: AppColors.textHint,
                fontSize: 14,
              ),
            ),
            TextSpan(
              text: asset.classificationLabel,
              style: TextStyle(
                color: classColor,
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFilePreview(BuildContext context) {
    final fi = asset.fileInfo!;
    IconData typeIcon;
    Color typeColor;

    switch (fi.fileExtension) {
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

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F3F5),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          // File type icon
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.cardBackground,
              borderRadius: BorderRadius.circular(8),
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Icon(Icons.cloud_outlined, size: 36, color: Colors.grey[300]),
                Positioned(
                  bottom: 4,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 6, vertical: 2),
                    decoration: BoxDecoration(
                      color: typeColor,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    child: Text(
                      fi.fileExtension.toUpperCase(),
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
          ),
          const SizedBox(width: 12),

          // File info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  fi.fileName,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 4),
                Row(
                  children: [
                    Text(
                      '${fi.fileSizeFormatted} of ${fi.fileSizeFormatted} •',
                      style: const TextStyle(
                        fontSize: 11,
                        color: AppColors.textHint,
                      ),
                    ),
                    const SizedBox(width: 6),
                    const Icon(Icons.check_circle,
                        color: Colors.green, size: 16),
                    const SizedBox(width: 4),
                    const Text(
                      'Completed',
                      style: TextStyle(fontSize: 11, color: Colors.green),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // Delete file icon
          GestureDetector(
            onTap: () {
              // TODO: Implement file deletion
            },
            child: const Icon(Icons.delete_outline,
                color: AppColors.textHint, size: 22),
          ),
        ],
      ),
    );
  }

  void _showDeleteDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: const Text(
          'Delete asset',
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
          ),
        ),
        content: const Text(
          'Are you sure you want to delete your asset?',
          style: TextStyle(fontSize: 14, color: AppColors.textSecondary),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'Cancel',
              style: TextStyle(
                color: AppColors.textSecondary,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(ctx); // Close dialog
              Navigator.pop(context); // Go back to list
              // TODO: Call repository deleteAsset
            },
            child: const Text(
              'Yes',
              style: TextStyle(
                color: AppColors.primaryBlue,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
