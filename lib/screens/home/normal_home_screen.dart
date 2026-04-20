// lib/screens/home/normal_home_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_app_bar.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/session_manager.dart';
import '../../data/models/asset_model.dart';
import '../../data/mock/mock_asset_repository.dart';

/// Home screen for normal (asset holder) accounts.
///
/// Layout from Figma: greeting, search bar, horizontally scrollable
/// category cards (Official Document, Photos, Videos), and a
/// "Learn More" section about Deletion / Transfer.
class NormalHomeScreen extends StatefulWidget {
  const NormalHomeScreen({Key? key}) : super(key: key);

  @override
  State<NormalHomeScreen> createState() => _NormalHomeScreenState();
}

class _NormalHomeScreenState extends State<NormalHomeScreen> {
  final _searchController = TextEditingController();
  final _repo = MockAssetRepository();
  List<AssetModel> _allAssets = [];
  List<AssetModel> _filteredAssets = [];

  @override
  void initState() {
    super.initState();
    _loadAssets();
    _searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAssets() async {
    final assets = await _repo.getAssets();
    if (!mounted) return;
    setState(() {
      _allAssets = assets;
      _filteredAssets = assets;
    });
  }

  void _onSearch() {
    final q = _searchController.text.trim().toLowerCase();
    setState(() {
      if (q.isEmpty) {
        _filteredAssets = _allAssets;
      } else {
        _filteredAssets = _allAssets.where((a) {
          return a.name.toLowerCase().contains(q) ||
              a.categoryLabel.toLowerCase().contains(q) ||
              (a.fileInfo?.fileName.toLowerCase().contains(q) ?? false);
        }).toList();
      }
    });
  }

  int _countByCategory(AssetCategory cat) {
    return _filteredAssets.where((a) => a.category == cat).length;
  }

  @override
  Widget build(BuildContext context) {
    final name = SessionManager.instance.displayName;
    return Scaffold(
      appBar: CustomAppBar(
        title: 'HI, ${name.toUpperCase()}',
        style: AppBarStyle.large,
        showBackButton: false,
      ),
      body: Column(
        children: [
          // ── Body ────────────────────────────────────────────
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Search bar
                  _buildSearchBar(),
                  const SizedBox(height: 24),

                  // Section title
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'YOUR DIGITAL ASSETS',
                        style: AppTextStyles.heading3.copyWith(
                          color: AppColors.primaryBlue,
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.2,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          Navigator.pushNamed(context, AppRouter.categoryAssets,
                              arguments: null);
                        },
                        child: const Text('View All',
                            style: TextStyle(
                                color: AppColors.primaryBlue,
                                fontSize: 13,
                                fontWeight: FontWeight.bold,
                                decoration: TextDecoration.underline)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Horizontally scrollable category cards
                  SizedBox(
                    height: 180,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildCategoryCard(
                          'OFFICIAL\nDOCUMENT',
                          Icons.description_outlined,
                          _countByCategory(AssetCategory.officialDocument),
                          () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.officialDocument,
                          ),
                        ),
                        const SizedBox(width: 14),
                        _buildCategoryCard(
                          'PHOTOS',
                          Icons.camera_alt_outlined,
                          _countByCategory(AssetCategory.photo),
                          () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.photo,
                          ),
                        ),
                        const SizedBox(width: 14),
                        _buildCategoryCard(
                          'VIDEOS',
                          Icons.videocam_outlined,
                          _countByCategory(AssetCategory.video),
                          () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.video,
                          ),
                        ),
                        const SizedBox(width: 14),
                        _buildCategoryCard(
                          'PERSONAL DEPTS',
                          Icons.description_outlined,
                          _countByCategory(AssetCategory.personalDept),
                          () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.personalDept,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),

                  // "Learn More" section
                  Text(
                    'LEARN MORE ABOUT WHAT WILL\nHAPPEN TO YOUR ASSETS',
                    style: AppTextStyles.heading3.copyWith(
                      color: AppColors.primaryBlue,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildInfoRow(
                    'Deletion',
                    'If you choose deletion, the asset will be permanently removed from our servers after your inactive period ends to ensure your total privacy.',
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow(
                    'Transfer to beneficiary',
                    'Assets can be assigned to designated beneficiaries, allowing them to be transferred upon the asset holder\'s death. All selected digital assets will be securely transferred, ensuring confidentiality and security.',
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.cardBackground,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: TextField(
        controller: _searchController,
        decoration: const InputDecoration(
          hintText: 'search',
          hintStyle: TextStyle(color: AppColors.textHint, fontSize: 14),
          prefixIcon: null,
          suffixIcon: Icon(Icons.search, color: AppColors.textHint),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildCategoryCard(
    String label,
    IconData icon,
    int count,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 160,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: const Color(0xFFB8C9D0),
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 8,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            const Spacer(),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                Expanded(
                  child: Text(
                    label,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                      letterSpacing: 1.0,
                      height: 1.3,
                    ),
                  ),
                ),
                Icon(icon, color: Colors.white70, size: 28),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String title, String description) {
    return GestureDetector(
      onTap: () => _showInfoDialog(title, description),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          color: AppColors.cardBackground,
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.divider),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                  color: AppColors.textPrimary,
                  letterSpacing: 0.8,
                ),
              ),
            ),
            const Text(
              'Details',
              style: TextStyle(
                fontSize: 13,
                color: AppColors.textHint,
                letterSpacing: 0.5,
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _showInfoDialog(String title, String description) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        title: Text(
          title,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 18,
            color: AppColors.textPrimary,
          ),
        ),
        content: Text(
          description,
          style: const TextStyle(
            fontSize: 14,
            color: AppColors.textSecondary,
            height: 1.5,
            letterSpacing: 0.3,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx),
            child: const Text(
              'I Understand',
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
