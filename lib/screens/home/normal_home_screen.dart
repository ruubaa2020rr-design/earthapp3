// lib/screens/home/normal_home_screen.dart
import 'package:flutter/material.dart';

import '../../core/routing/app_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../data/mock/mock_asset_repository.dart';
import '../../data/models/asset_model.dart';
import '../../services/session_manager.dart';
import '../../widgets/custom_app_bar.dart';

/// Home screen for normal (asset holder) accounts.
///
/// Layout: greeting, search bar, horizontally scrollable category cards,
/// and a "Learn More" section about Deletion / Transfer.
class NormalHomeScreen extends StatefulWidget {
  const NormalHomeScreen({Key? key}) : super(key: key);

  @override
  State<NormalHomeScreen> createState() => _NormalHomeScreenState();
}

class _NormalHomeScreenState extends State<NormalHomeScreen> {
  final TextEditingController _searchController = TextEditingController();
  final MockAssetRepository _repo = MockAssetRepository();

  List<AssetModel> _allAssets = <AssetModel>[];
  List<AssetModel> _filteredAssets = <AssetModel>[];

  @override
  void initState() {
    super.initState();
    _loadAssets();
    _searchController.addListener(_onSearch);
  }

  @override
  void dispose() {
    _searchController.removeListener(_onSearch);
    _searchController.dispose();
    super.dispose();
  }

  Future<void> _loadAssets() async {
    final List<AssetModel> assets = await _repo.getAssets();
    if (!mounted) return;

    setState(() {
      _allAssets = assets;
      _filteredAssets = assets;
    });
  }

  void _onSearch() {
    final String q = _searchController.text.trim().toLowerCase();

    setState(() {
      if (q.isEmpty) {
        _filteredAssets = _allAssets;
      } else {
        _filteredAssets = _allAssets.where((AssetModel a) {
          return a.name.toLowerCase().contains(q) ||
              a.categoryLabel.toLowerCase().contains(q) ||
              (a.fileInfo?.fileName.toLowerCase().contains(q) ?? false);
        }).toList();
      }
    });
  }

  int _countByCategory(AssetCategory cat) {
    return _filteredAssets.where((AssetModel a) => a.category == cat).length;
  }

  Color _mix(Color base, Color target, double amount) {
    return Color.lerp(base, target, amount) ?? base;
  }

  @override
  Widget build(BuildContext context) {
    final String name = SessionManager.instance.displayName;

    return Scaffold(
      appBar: CustomAppBar(
        title: 'HI, ${name.toUpperCase()}',
        style: AppBarStyle.large,
        showBackButton: false,
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildSearchBar(),
                  const SizedBox(height: 24),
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
                          Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: null,
                          );
                        },
                        child: const Text(
                          'View All',
                          style: TextStyle(
                            color: AppColors.primaryBlue,
                            fontSize: 13,
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  SizedBox(
                    height: 190,
                    child: ListView(
                      scrollDirection: Axis.horizontal,
                      children: [
                        _buildCategoryCard(
                          label: 'OFFICIAL\nDOCUMENT',
                          icon: Icons.description_outlined,
                          count:
                              _countByCategory(AssetCategory.officialDocument),
                          baseColor: const Color(0xFF95A7BF),
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.officialDocument,
                          ),
                        ),
                        const SizedBox(width: 14),
                        _buildCategoryCard(
                          label: 'PHOTOS',
                          icon: Icons.camera_alt_outlined,
                          count: _countByCategory(AssetCategory.photo),
                          baseColor: const Color(0xFF99B5AE),
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.photo,
                          ),
                        ),
                        const SizedBox(width: 14),
                        _buildCategoryCard(
                          label: 'VIDEOS',
                          icon: Icons.videocam_outlined,
                          count: _countByCategory(AssetCategory.video),
                          baseColor: const Color(0xFF98A3BD),
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.video,
                          ),
                        ),
                        const SizedBox(width: 14),
                        _buildCategoryCard(
                          label: 'PERSONAL DEPTS',
                          icon: Icons.description_outlined,
                          count: _countByCategory(AssetCategory.personalDept),
                          baseColor: const Color(0xFFB0A6C1),
                          onTap: () => Navigator.pushNamed(
                            context,
                            AppRouter.categoryAssets,
                            arguments: AssetCategory.personalDept,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 50),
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
          suffixIcon: Icon(Icons.search, color: AppColors.textHint),
          border: InputBorder.none,
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        ),
      ),
    );
  }

  Widget _buildCategoryCard({
    required String label,
    required IconData icon,
    required int count,
    required Color baseColor,
    required VoidCallback onTap,
  }) {
    final Color backgroundTop = _mix(baseColor, Colors.white, 0.08);
    final Color backgroundBottom = _mix(baseColor, Colors.black, 0.08);
    final Color pillColor = Colors.black.withOpacity(0.35);

    return Material(
      color: Colors.transparent,
      borderRadius: BorderRadius.circular(26),
      child: InkWell(
        borderRadius: BorderRadius.circular(26),
        onTap: onTap,
        child: Container(
          width: 176,
          height: 186,
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: <Color>[
                backgroundTop,
                baseColor,
                backgroundBottom,
              ],
            ),
            borderRadius: BorderRadius.circular(26),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withOpacity(0.12),
                blurRadius: 18,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: Stack(
            children: [
              Positioned(
                top: 14,
                left: 14,
                right: 14,
                bottom: 70,
                child: Row(
                  children: [
                    Expanded(
                      child: Container(
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(18),
                          border: Border.all(
                            color: Colors.white.withOpacity(0.10),
                            width: 1,
                          ),
                        ),
                        child: Center(
                          child: Icon(
                            icon,
                            size: 44,
                            color: Colors.white.withOpacity(0.72),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        children: [
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.14),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                          const SizedBox(height: 12),
                          Expanded(
                            child: Container(
                              width: double.infinity,
                              decoration: BoxDecoration(
                                color: Colors.white.withOpacity(0.10),
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: const SizedBox.shrink(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Positioned(
                top: 14,
                right: 14,
                child: Container(
                  width: 44,
                  height: 26,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.20),
                    borderRadius: BorderRadius.circular(13),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.15),
                      width: 1,
                    ),
                  ),
                  child: Center(
                    child: Text(
                      count.toString(),
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 14,
                right: 14,
                bottom: 14,
                child: Container(
                  height: 54,
                  padding: const EdgeInsets.symmetric(horizontal: 14),
                  decoration: BoxDecoration(
                    color: pillColor,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: Colors.white.withOpacity(0.12),
                      width: 1,
                    ),
                  ),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          label,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                            fontSize: 12.5,
                            letterSpacing: 1.0,
                            height: 1.15,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Container(
                        width: 34,
                        height: 34,
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.16),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(
                          icon,
                          color: Colors.white.withOpacity(0.95),
                          size: 20,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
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
      builder: (BuildContext ctx) => AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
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
