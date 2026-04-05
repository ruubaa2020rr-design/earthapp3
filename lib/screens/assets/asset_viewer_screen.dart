// lib/screens/assets/asset_viewer_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../data/models/asset_model.dart';

class AssetViewerScreen extends StatelessWidget {
  final AssetModel asset;

  const AssetViewerScreen({Key? key, required this.asset}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: asset.name,
        style: AppBarStyle.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _buildAssetContent(context),
            const SizedBox(height: 32),
            _buildDownloadButton(),
          ],
        ),
      ),
    );
  }

  Widget _buildAssetContent(BuildContext context) {
    switch (asset.category) {
      case AssetCategory.officialDocument:
        return _buildDocumentViewer();
      case AssetCategory.photo:
        return _buildPhotoViewer();
      case AssetCategory.video:
        return _buildVideoViewer();
    }
  }

  Widget _buildDocumentViewer() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Document Metadata & Contents',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          const Divider(height: 32),
          _buildInfoRow('Name', asset.name),
          const SizedBox(height: 12),
          _buildInfoRow('Classification', asset.classificationLabel),
          const SizedBox(height: 12),
          _buildInfoRow('Last Edited',
              asset.lastEdited?.toLocal().toString().split(' ')[0] ?? 'N/A'),
          const SizedBox(height: 12),
          if (asset.fileInfo != null) ...[
            _buildInfoRow('File Name', asset.fileInfo!.fileName),
            const SizedBox(height: 12),
            _buildInfoRow('File Size', asset.fileInfo!.fileSizeFormatted),
          ],
          const SizedBox(height: 24),
          const Text(
            'Preview',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(8),
            ),
            child: const Center(
              child: Icon(Icons.picture_as_pdf, size: 64, color: Colors.grey),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPhotoViewer() {
    return Container(
      height: 400,
      decoration: BoxDecoration(
        color: Colors.grey[200],
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.divider),
      ),
      child: const Center(
        child: Icon(Icons.image_outlined, size: 100, color: Colors.grey),
      ),
    );
  }

  Widget _buildVideoViewer() {
    return Column(
      children: [
        Container(
          height: 300,
          decoration: BoxDecoration(
            color: Colors.black87,
            borderRadius: BorderRadius.circular(16),
          ),
          child: const Center(
            child: Icon(Icons.play_circle_fill, size: 64, color: Colors.white),
          ),
        ),
        const SizedBox(height: 16),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            IconButton(icon: const Icon(Icons.settings), onPressed: () {}),
            const Text('Video Settings',
                style: TextStyle(color: AppColors.textSecondary)),
          ],
        )
      ],
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label,
            style: const TextStyle(color: AppColors.textHint, fontSize: 14)),
        Text(value,
            style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14)),
      ],
    );
  }

  Widget _buildDownloadButton() {
    return ElevatedButton.icon(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primaryBlue,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: const Icon(Icons.download),
      label: const Text('Download',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}
