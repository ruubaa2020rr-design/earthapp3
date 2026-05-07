// lib/screens/assets/asset_viewer_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../data/models/asset_model.dart';
import '../../services/session_manager.dart';
import '../../data/models/user_model.dart';
import '../../data/mock/mock_asset_repository.dart';

class AssetViewerScreen extends StatefulWidget {
  final AssetModel asset;

  const AssetViewerScreen({Key? key, required this.asset}) : super(key: key);

  @override
  State<AssetViewerScreen> createState() => _AssetViewerScreenState();
}

class _AssetViewerScreenState extends State<AssetViewerScreen> {
  late AssetModel _asset;

  @override
  void initState() {
    super.initState();
    _asset = widget.asset;
  }

  bool get _isNormalUser =>
      SessionManager.instance.currentUser?.accountType == AccountType.normal;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(
        title: _asset.name,
        style: AppBarStyle.primary,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ── "Sent by" badge for beneficiary users ────────────
            if (!_isNormalUser && _asset.senderName != null)
              _buildSentByBadge(),

            _buildAssetContent(context),
            const SizedBox(height: 32),
            if (_asset.category == AssetCategory.personalDept && _isNormalUser)
              _buildDebtActions(context)
            else if (_asset.category == AssetCategory.personalDept &&
                !_isNormalUser)
              const SizedBox.shrink()
            else if (!_isNormalUser)
              const SizedBox.shrink()
            else
              _buildDownloadButton(),
          ],
        ),
      ),
    );
  }

  /// Beautiful "Sent by" badge displayed at the top for beneficiary users.
  Widget _buildSentByBadge() {
    return Container(
      margin: const EdgeInsets.only(bottom: 20),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            AppColors.primaryBlue.withOpacity(0.08),
            AppColors.greenMid.withOpacity(0.08),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: AppColors.primaryBlue.withOpacity(0.2),
        ),
      ),
      child: Row(
        children: [
          // User avatar icon
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              color: AppColors.primaryBlue.withOpacity(0.12),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.person,
              color: AppColors.primaryBlue,
              size: 24,
            ),
          ),
          const SizedBox(width: 14),

          // "Sent by" text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Sent by',
                  style: TextStyle(
                    fontSize: 12,
                    color: AppColors.textHint,
                    fontWeight: FontWeight.w500,
                    letterSpacing: 0.5,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  _asset.senderName!,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryBlue,
                  ),
                ),
              ],
            ),
          ),

          // Small arrow icon
          Icon(
            Icons.verified,
            color: AppColors.greenMid,
            size: 22,
          ),
        ],
      ),
    );
  }

  Widget _buildAssetContent(BuildContext context) {
    switch (_asset.category) {
      case AssetCategory.officialDocument:
        return _buildDocumentViewer();
      case AssetCategory.photo:
        return _buildPhotoViewer();
      case AssetCategory.video:
        return _buildVideoViewer();
      case AssetCategory.personalDept:
        return _buildPersonalDeptViewer();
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
          _buildInfoRow('Name', _asset.name),
          const SizedBox(height: 12),
          _buildInfoRow('Classification', _asset.classificationLabel),
          const SizedBox(height: 12),
          _buildInfoRow('Last Edited',
              _asset.lastEdited?.toLocal().toString().split(' ')[0] ?? 'N/A'),
          const SizedBox(height: 12),
          if (_asset.fileInfo != null) ...[
            _buildInfoRow('File Name', _asset.fileInfo!.fileName),
            const SizedBox(height: 12),
            _buildInfoRow('File Size', _asset.fileInfo!.fileSizeFormatted),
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

  Widget _buildPersonalDeptViewer() {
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
            'Personal Debt Details',
            style: TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryBlue,
            ),
          ),
          const Divider(height: 32),
          _buildInfoRow('Debt Type', _asset.debtType ?? 'N/A'),
          const SizedBox(height: 12),
          _buildInfoRow('Name', _asset.name),
          const SizedBox(height: 12),
          _buildInfoRow('Description', _asset.description ?? 'N/A'),
          if (_asset.fileInfo != null) ...[
            const SizedBox(height: 12),
            _buildInfoRow('Supporting Doc', _asset.fileInfo!.fileName),
          ],
        ],
      ),
    );
  }

  void _showEditDebtDialog(BuildContext context) {
    final nameController = TextEditingController(text: _asset.name);
    final descController = TextEditingController(text: _asset.description);
    String? selectedType = _asset.debtType;
    final formKey = GlobalKey<FormState>();

    final List<String> debtTypes = [
      'قضاء صيام',
      'كفارة حلف',
      'اشتراك جمعيه',
      'زكاة ذهب',
      'أخرى',
    ];

    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) {
        return StatefulBuilder(
          builder: (BuildContext context, StateSetter setModalState) {
            return Container(
              padding: EdgeInsets.only(
                bottom: MediaQuery.of(ctx).viewInsets.bottom,
              ),
              decoration: const BoxDecoration(
                color: AppColors.scaffoldBackground,
                borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
              ),
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(24),
                child: Form(
                  key: formKey,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Center(
                        child: Text(
                          'Edit Debt Information',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.primaryBlue),
                        ),
                      ),
                      const SizedBox(height: 24),
                      DropdownButtonFormField<String>(
                        value: debtTypes.contains(selectedType)
                            ? selectedType
                            : null,
                        decoration: InputDecoration(
                          labelText: 'Category',
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        items: debtTypes
                            .map((t) =>
                                DropdownMenuItem(value: t, child: Text(t)))
                            .toList(),
                        onChanged: (val) {
                          setModalState(() {
                            selectedType = val;
                          });
                        },
                        validator: (v) => v == null ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: nameController,
                        decoration: InputDecoration(
                          labelText: 'Name',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      const SizedBox(height: 16),
                      TextFormField(
                        controller: descController,
                        maxLines: 3,
                        decoration: InputDecoration(
                          labelText: 'Description',
                          border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(8)),
                          filled: true,
                          fillColor: Colors.white,
                        ),
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      const SizedBox(height: 32),
                      ElevatedButton(
                        onPressed: () async {
                          if (formKey.currentState!.validate() &&
                              selectedType != null) {
                            final updatedAsset = _asset.copyWith(
                              name: nameController.text.trim(),
                              description: descController.text.trim(),
                              debtType: selectedType,
                            );

                            final repo = MockAssetRepository();
                            await repo.updateAsset(updatedAsset);

                            setState(() {
                              _asset = updatedAsset;
                            });

                            Navigator.pop(ctx);
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(
                                  content: Text('Debt Information Updated!')),
                            );
                          }
                        },
                        style: ElevatedButton.styleFrom(
                          minimumSize: const Size(double.infinity, 50),
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                        ),
                        child: const Text('Save Changes',
                            style: TextStyle(
                                fontSize: 16, fontWeight: FontWeight.bold)),
                      ),
                      const SizedBox(height: 16),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }

  void _confirmDeleteDebt(BuildContext context) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Debt'),
        content: const Text(
            'Are you sure you want to permanently delete this debt record?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () async {
              Navigator.pop(ctx);
              final repo = MockAssetRepository();
              if (_asset.id != null) {
                await repo.deleteAsset(_asset.id!);
              }
              Navigator.pop(context); // Exit viewer screen
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Debt deleted successfully!')),
              );
            },
            child: const Text('Delete', style: TextStyle(color: Colors.red)),
          ),
        ],
      ),
    );
  }

  Widget _buildDebtActions(BuildContext context) {
    return Column(
      children: [
        ElevatedButton.icon(
          onPressed: () => _showEditDebtDialog(context),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.edit),
          label: const Text('Edit Debt Information',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
        const SizedBox(height: 12),
        ElevatedButton.icon(
          onPressed: () => _confirmDeleteDebt(context),
          style: ElevatedButton.styleFrom(
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: const BorderSide(color: Colors.red)),
            minimumSize: const Size(double.infinity, 50),
          ),
          icon: const Icon(Icons.delete_outline),
          label: const Text('Delete Debt',
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
        ),
      ],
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
        Expanded(
          child: Text(
            value,
            textAlign: TextAlign.end,
            style: const TextStyle(
                color: AppColors.textPrimary,
                fontWeight: FontWeight.w600,
                fontSize: 14),
          ),
        ),
      ],
    );
  }

  Widget _buildDownloadButton() {
    return ElevatedButton.icon(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 16),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
      icon: const Icon(Icons.download),
      label: const Text('Download',
          style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
    );
  }
}
