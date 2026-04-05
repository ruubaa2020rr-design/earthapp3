// lib/screens/main_shell.dart
import 'package:flutter/material.dart';
import '../core/theme/app_colors.dart';
import '../core/routing/app_router.dart';
import '../services/session_manager.dart';
import 'home/normal_home_screen.dart';
import 'home/beneficiary_home_screen.dart';
import 'settings/settings_screen.dart';
import 'beneficiary/my_beneficiary_screen.dart';
import 'assets/add_asset_category_screen.dart';

/// Main app shell that wraps the primary screens in a [PageView]
/// for swipe navigation, synced with a bottom navigation bar.
///
/// Adapts its pages and nav bar based on the current account type
/// (normal vs beneficiary) from [SessionManager].
class MainShell extends StatefulWidget {
  const MainShell({Key? key}) : super(key: key);

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  late PageController _pageController;
  int _currentIndex = 0;

  bool get _isBeneficiary => SessionManager.instance.isBeneficiary;

  List<Widget> get _pages {
    if (_isBeneficiary) {
      return const [
        BeneficiaryHomeScreen(),
        SettingsScreen(),
      ];
    }
    return const [
      NormalHomeScreen(),
      AddAssetCategoryScreen(),
      MyBeneficiaryScreen(),
      SettingsScreen(),
    ];
  }

  List<_NavItemData> get _navItems {
    if (_isBeneficiary) {
      return [
        _NavItemData(icon: Icons.home_outlined, label: 'Home'),
        _NavItemData(icon: Icons.settings, label: 'Settings'),
      ];
    }
    return [
      _NavItemData(icon: Icons.home_outlined, label: 'Home'),
      _NavItemData(icon: Icons.description_outlined, label: 'Add'),
      _NavItemData(icon: Icons.person_outline, label: 'Beneficiary'),
      _NavItemData(icon: Icons.settings, label: 'Settings'),
    ];
  }

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _onPageChanged(int index) {
    setState(() => _currentIndex = index);
  }

  void _onNavTap(int index) {
    _pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: PageView(
        controller: _pageController,
        onPageChanged: _onPageChanged,
        children: _pages,
      ),
      bottomNavigationBar: _buildNavBar(),
    );
  }

  Widget _buildNavBar() {
    return Container(
      height: 70,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: List.generate(_navItems.length, (i) {
          final item = _navItems[i];
          final isActive = _currentIndex == i;
          return GestureDetector(
            onTap: () => _onNavTap(i),
            behavior: HitTestBehavior.opaque,
            child: SizedBox(
              width: 56,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    item.icon,
                    color:
                        isActive ? AppColors.primaryBlue : AppColors.textHint,
                    size: 26,
                  ),
                  const SizedBox(height: 4),
                  if (isActive)
                    Container(
                      width: 5,
                      height: 5,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.primaryBlue,
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavItemData {
  final IconData icon;
  final String label;

  const _NavItemData({required this.icon, required this.label});
}
