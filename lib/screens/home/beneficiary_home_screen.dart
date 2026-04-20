// lib/screens/home/beneficiary_home_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_app_bar.dart';
import '../../core/theme/app_text_styles.dart';
import '../../services/session_manager.dart';
import '../../data/models/asset_model.dart';
import '../../data/mock/mock_asset_repository.dart';

/// Home screen for beneficiary accounts.
///
/// Layout from Figma: greeting, search bar, 3 stacked full-width
/// category cards (Official Document, Photos, Videos).
class BeneficiaryHomeScreen extends StatefulWidget {
  const BeneficiaryHomeScreen({Key? key}) : super(key: key);

  @override
  State<BeneficiaryHomeScreen> createState() => _BeneficiaryHomeScreenState();
}

class _BeneficiaryHomeScreenState extends State<BeneficiaryHomeScreen> {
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

                  // Section title + View All
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          'YOUR INHERITED DIGITAL\nASSETS',
                          style: AppTextStyles.heading3.copyWith(
                            color: AppColors.primaryBlue,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.0,
                          ),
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

                  // 3 stacked category cards
                  _buildCategoryCard(
                    'OFFICIAL DOCUMENT',
                    Icons.description_outlined,
                    () => Navigator.pushNamed(
                      context,
                      AppRouter.categoryAssets,
                      arguments: AssetCategory.officialDocument,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    'PHOTOS',
                    Icons.camera_alt_outlined,
                    () => Navigator.pushNamed(
                      context,
                      AppRouter.categoryAssets,
                      arguments: AssetCategory.photo,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    'VIDEOS',
                    Icons.videocam_outlined,
                    () => Navigator.pushNamed(
                      context,
                      AppRouter.categoryAssets,
                      arguments: AssetCategory.video,
                    ),
                  ),
                  const SizedBox(height: 16),
                  _buildCategoryCard(
                    'PERSONAL DEPTS',
                    Icons.description_outlined,
                    () => Navigator.pushNamed(
                      context,
                      AppRouter.categoryAssets,
                      arguments: AssetCategory.personalDept,
                    ),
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

  Widget _buildCategoryCard(
    String label,
    IconData icon,
    VoidCallback onTap,
  ) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        height: 150,
        padding: const EdgeInsets.all(20),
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
                Text(
                  label,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w800,
                    fontSize: 14,
                    letterSpacing: 1.0,
                  ),
                ),
                Icon(icon, color: Colors.white70, size: 32),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
