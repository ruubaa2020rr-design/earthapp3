// lib/screens/assets/asset_viewer_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../data/models/asset_model.dart';
import '../../services/session_manager.dart';
import '../../data/models/user_model.dart';
import '../../data/mock/mock_asset_repository.dart';
import '../../widgets/viewers/image_viewer_screen.dart';
import '../../widgets/viewers/video_player_screen.dart';
import '../../widgets/viewers/pdf_viewer_screen.dart';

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
          const Icon(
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

  // ═══════════════════════════════════════════════════════════════════
  //  DOCUMENT VIEWER
  // ═══════════════════════════════════════════════════════════════════
  Widget _buildDocumentViewer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Metadata card ──
        Container(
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
                'Document Details',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryBlue,
                ),
              ),
              const Divider(height: 32),
              _buildInfoRow('Name', _asset.name),
              const SizedBox(height: 12),
              if (_asset.classification != null) ...[
                _buildClassificationRow(),
                const SizedBox(height: 12),
              ],
              _buildInfoRow(
                'Last Edited',
                _asset.lastEdited?.toLocal().toString().split(' ')[0] ?? 'N/A',
              ),
              const SizedBox(height: 12),
              if (_asset.fileInfo != null) ...[
                _buildInfoRow('File Name', _asset.fileInfo!.fileName),
                const SizedBox(height: 12),
                _buildInfoRow('File Size', _asset.fileInfo!.fileSizeFormatted),
              ],
            ],
          ),
        ),

        const SizedBox(height: 20),

        // ── Document preview ──
        const Text(
          'Document Preview',
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 12),
        GestureDetector(
          onTap: () => _openFullScreenPreview(context),
          child: Container(
            height: 400,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.divider),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(12),
              child: _asset.fileInfo?.previewUrl != null
                  ? Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          _asset.fileInfo!.previewUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) =>
                              _buildDocumentPlaceholder(),
                        ),
                        // Tap to expand overlay
                        Positioned(
                          bottom: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.fullscreen,
                                    color: Colors.white, size: 16),
                                SizedBox(width: 4),
                                Text(
                                  'Tap to view',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : _buildPdfTapToOpen(),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildDocumentPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.picture_as_pdf, size: 64, color: Colors.red[300]),
          const SizedBox(height: 12),
          Text(
            'Preview not available',
            style: TextStyle(color: Colors.grey[500], fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildPdfTapToOpen() {
    return Container(
      color: Colors.grey[100],
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.picture_as_pdf, size: 80, color: Colors.red),
            const SizedBox(height: 16),
            const Text(
              'PDF Document',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.open_in_full, color: Colors.white, size: 16),
                  SizedBox(width: 8),
                  Text('Tap to Open Document',
                      style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildClassificationRow() {
    Color classColor;
    switch (_asset.classification!) {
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
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Text('Classification',
            style: TextStyle(color: AppColors.textHint, fontSize: 14)),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: classColor.withOpacity(0.12),
            borderRadius: BorderRadius.circular(6),
          ),
          child: Text(
            _asset.classificationLabel,
            style: TextStyle(
              color: classColor,
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ),
      ],
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  //  PHOTO VIEWER — full image with pinch-to-zoom
  // ═══════════════════════════════════════════════════════════════════
  Widget _buildPhotoViewer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Photo name + metadata ──
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            children: [
              _buildInfoRow('Name', _asset.name),
              if (_asset.fileInfo != null) ...[
                const SizedBox(height: 10),
                _buildInfoRow('File', _asset.fileInfo!.fileName),
                const SizedBox(height: 10),
                _buildInfoRow('Size', _asset.fileInfo!.fileSizeFormatted),
              ],
              const SizedBox(height: 10),
              _buildInfoRow(
                'Date',
                _asset.lastEdited?.toLocal().toString().split(' ')[0] ?? 'N/A',
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),

        // ── Image viewer ──
        GestureDetector(
          onTap: () => _openFullScreenPreview(context),
          child: Container(
            constraints: const BoxConstraints(minHeight: 300),
            decoration: BoxDecoration(
              color: Colors.grey[100],
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppColors.divider),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: _asset.fileInfo?.previewUrl != null
                  ? Stack(
                      children: [
                        Image.asset(
                          _asset.fileInfo!.previewUrl!,
                          width: double.infinity,
                          fit: BoxFit.contain,
                          errorBuilder: (_, __, ___) => SizedBox(
                            height: 300,
                            child: _buildPhotoPlaceholder(),
                          ),
                        ),
                        // Tap hint
                        Positioned(
                          bottom: 12,
                          right: 12,
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 10,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.black54,
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: const [
                                Icon(Icons.zoom_in,
                                    color: Colors.white, size: 16),
                                SizedBox(width: 4),
                                Text(
                                  'Tap to view image',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 11,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    )
                  : SizedBox(
                      height: 300,
                      child: _buildImageTapToOpen(),
                    ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildPhotoPlaceholder() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.image_outlined, size: 80, color: Colors.grey[300]),
          const SizedBox(height: 12),
          Text(
            'Image not available',
            style: TextStyle(color: Colors.grey[500], fontSize: 14),
          ),
        ],
      ),
    );
  }

  Widget _buildImageTapToOpen() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Icon(Icons.image, size: 80, color: AppColors.primaryBlue),
          const SizedBox(height: 16),
          const Text(
            'Photo',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            decoration: BoxDecoration(
              color: AppColors.primaryBlue,
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: const [
                Icon(Icons.open_in_full, color: Colors.white, size: 16),
                SizedBox(width: 8),
                Text('Tap to View Photo',
                    style: TextStyle(color: Colors.white)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  //  VIDEO VIEWER — thumbnail with play button overlay + metadata
  // ═══════════════════════════════════════════════════════════════════
  Widget _buildVideoViewer() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ── Video thumbnail / launcher ──
        GestureDetector(
          onTap: () => _openFullScreenPreview(context),
          child: Container(
            height: 240,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.black,
            borderRadius: BorderRadius.circular(16),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              fit: StackFit.expand,
              children: [
                // Thumbnail
                if (_asset.fileInfo?.previewUrl != null)
                  Image.asset(
                    _asset.fileInfo!.previewUrl!,
                    fit: BoxFit.cover,
                    color: Colors.black.withOpacity(0.3),
                    colorBlendMode: BlendMode.darken,
                    errorBuilder: (_, __, ___) => Container(
                      color: Colors.black87,
                    ),
                  )
                else
                  _buildVideoTapToOpen(),
              ],
            ),
          ),
        ),
        ),

        const SizedBox(height: 16),

        // ── Video metadata ──
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.cardBackground,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: AppColors.divider),
          ),
          child: Column(
            children: [
              _buildInfoRow('Name', _asset.name),
              if (_asset.fileInfo != null) ...[
                const SizedBox(height: 10),
                _buildInfoRow('File', _asset.fileInfo!.fileName),
                const SizedBox(height: 10),
                _buildInfoRow('Size', _asset.fileInfo!.fileSizeFormatted),
              ],
              const SizedBox(height: 10),
              _buildInfoRow(
                'Date',
                _asset.lastEdited?.toLocal().toString().split(' ')[0] ?? 'N/A',
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildVideoTapToOpen() {
    return Container(
      color: Colors.black87,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.videocam, size: 80, color: AppColors.greenMid),
            const SizedBox(height: 16),
            const Text(
              'Video File',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white),
            ),
            const SizedBox(height: 12),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                color: AppColors.primaryBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: const [
                  Icon(Icons.play_arrow, color: Colors.white, size: 16),
                  SizedBox(width: 8),
                  Text('Tap to Play Video',
                      style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  //  PERSONAL DEBT VIEWER
  // ═══════════════════════════════════════════════════════════════════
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
            const SizedBox(height: 20),
            const Text(
              'Supporting Document',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 12),
            _buildDebtSupportingDocCard(),
          ],
        ],
      ),
    );
  }

  Widget _buildDebtSupportingDocCard() {
    final url = _asset.fileInfo?.fileUrl ?? _asset.fileInfo?.previewUrl;
    if (url == null) return const SizedBox.shrink();
    
    final isPdf = url.toLowerCase().endsWith('.pdf');
    final isVideo = url.toLowerCase().endsWith('.mp4') || url.toLowerCase().endsWith('.mov');
    final isImage = url.toLowerCase().endsWith('.png') || 
                    url.toLowerCase().endsWith('.jpg') || 
                    url.toLowerCase().endsWith('.jpeg');

    return GestureDetector(
      onTap: () => _openFullScreenPreview(context),
      child: Container(
        height: 200,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.divider),
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(12),
          child: isPdf 
              ? _buildPdfTapToOpen() 
              : isVideo 
                  ? _buildVideoTapToOpen() 
                  : isImage 
                      ? _buildImageTapToOpen()
                      : Container(
                          color: Colors.grey[100],
                          child: Center(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                const Icon(Icons.insert_drive_file, size: 64, color: Colors.grey),
                                const SizedBox(height: 12),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                                  decoration: BoxDecoration(
                                    color: AppColors.primaryBlue,
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: const [
                                      Icon(Icons.open_in_new, color: Colors.white, size: 16),
                                      SizedBox(width: 8),
                                      Text('View File', style: TextStyle(color: Colors.white)),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
        ),
      ),
    );
  }

  // ═══════════════════════════════════════════════════════════════════
  //  OPEN REUSABLE VIEWERS
  // ═══════════════════════════════════════════════════════════════════
  void _openFullScreenPreview(BuildContext context) {
    // Determine the primary URL to launch (prefer fileUrl over previewUrl for actual viewing)
    final url = _asset.fileInfo?.fileUrl ?? _asset.fileInfo?.previewUrl;
    if (url == null) return;
    
    // Check asset category and extension to decide which screen to push
    final isPdf = url.toLowerCase().endsWith('.pdf') || 
                  _asset.category == AssetCategory.officialDocument;
                  
    final isVideo = url.toLowerCase().endsWith('.mp4') || 
                    url.toLowerCase().endsWith('.mov') || 
                    _asset.category == AssetCategory.video;
                    
    final isImage = url.toLowerCase().endsWith('.png') || 
                    url.toLowerCase().endsWith('.jpg') || 
                    url.toLowerCase().endsWith('.jpeg') || 
                    _asset.category == AssetCategory.photo;

    if (isPdf) {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => PdfViewerScreen(pdfUrl: url, name: _asset.name),
      ));
    } else if (isVideo) {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => VideoPlayerScreen(videoUrl: url, name: _asset.name),
      ));
    } else if (isImage) {
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => ImageViewerScreen(imageUrl: url, name: _asset.name),
      ));
    } else {
      // Fallback to ImageViewer if unknown
      Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => ImageViewerScreen(imageUrl: url, name: _asset.name),
      ));
    }
  }

  // ═══════════════════════════════════════════════════════════════════
  //  DEBT ACTIONS (edit + delete)
  // ═══════════════════════════════════════════════════════════════════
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
              Navigator.pop(context);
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

  // ═══════════════════════════════════════════════════════════════════
  //  SHARED WIDGETS
  // ═══════════════════════════════════════════════════════════════════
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
