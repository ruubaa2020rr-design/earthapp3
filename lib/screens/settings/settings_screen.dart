import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/setting_item.dart';
import '../../services/session_manager.dart';

/// Settings screen – general preferences & about section.
class SettingsScreen extends StatelessWidget {
  const SettingsScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).padding.bottom + 80.0;

    return Scaffold(
      appBar: const CustomAppBar(title: 'SETTINGS', showBackButton: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20, 20, 20, bottomPadding),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'General',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            SettingItem(
              icon: Icons.person_outline,
              title: 'Account Information',
              onTap: () => Navigator.pushNamed(context, AppRouter.accountInfo),
            ),
            const Divider(),
            SettingItem(
              icon: Icons.language,
              title: 'Language',
              onTap: () {},
            ),
            const Divider(),
            SettingItem(
              icon: Icons.brightness_6_outlined,
              title: 'Appearance',
              onTap: () {},
            ),
            const Divider(),
            SettingItem(
              icon: Icons.logout,
              title: 'Log out',
              onTap: () {
                SessionManager.instance.clear();
                Navigator.pushNamedAndRemoveUntil(
                  context,
                  AppRouter.intro,
                  (route) => false,
                );
              },
            ),
            const Divider(),
            const SizedBox(height: 30),
            const Text(
              'About Erth',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: AppColors.textPrimary,
              ),
            ),
            const SizedBox(height: 20),
            SettingItem(
              icon: Icons.email_outlined,
              title: 'Contact us',
              onTap: () {
                showModalBottomSheet(
                  context: context,
                  shape: const RoundedRectangleBorder(
                    borderRadius:
                        BorderRadius.vertical(top: Radius.circular(20)),
                  ),
                  builder: (context) {
                    return Padding(
                      padding: const EdgeInsets.all(24.0),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Icon(Icons.email_outlined,
                              size: 48, color: AppColors.primaryBlue),
                          const SizedBox(height: 16),
                          const Text(
                            'Contact Us',
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: AppColors.textPrimary,
                            ),
                          ),
                          const SizedBox(height: 16),
                          const Text(
                            'You can reach us anytime via email. We will get back to you as soon as possible.',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                                fontSize: 14, color: AppColors.textSecondary),
                          ),
                          const SizedBox(height: 24),
                          Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 16, vertical: 12),
                            decoration: BoxDecoration(
                              color: AppColors.inputBackground,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                const Text(
                                  'erth.dlms@gmail.com',
                                  style: TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                                IconButton(
                                  icon: const Icon(Icons.copy,
                                      color: AppColors.primaryBlue),
                                  onPressed: () {
                                    Clipboard.setData(const ClipboardData(
                                        text: 'erth.dlms@gmail.com'));
                                    Navigator.pop(context);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      const SnackBar(
                                        content:
                                            Text('Email copied to clipboard'),
                                        behavior: SnackBarBehavior.floating,
                                      ),
                                    );
                                  },
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 20),
                        ],
                      ),
                    );
                  },
                );
              },
            ),
            const Divider(),
            SettingItem(
              icon: Icons.delete_outline,
              title: 'Delete Account',
              textColor: AppColors.error,
              onTap: () {
                showDialog(
                  context: context,
                  builder: (ctx) => AlertDialog(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16)),
                    title: const Text(
                      'Delete Account',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    content: const Text(
                      'Are you sure you want to delete your account? This action cannot be undone and all your data will be permanently removed.',
                      style: TextStyle(
                          fontSize: 14, color: AppColors.textSecondary),
                    ),
                    actions: [
                      TextButton(
                        onPressed: () => Navigator.pop(ctx),
                        child: const Text('Cancel',
                            style: TextStyle(color: Colors.grey)),
                      ),
                      TextButton(
                        onPressed: () {
                          Navigator.pop(ctx); // close dialog
                          SessionManager.instance.clear();
                          Navigator.pushNamedAndRemoveUntil(
                            context,
                            AppRouter.intro,
                            (route) => false,
                          );
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                              content: Text('Account deleted successfully'),
                              behavior: SnackBarBehavior.floating,
                            ),
                          );
                        },
                        child: const Text('Delete',
                            style: TextStyle(color: AppColors.error)),
                      ),
                    ],
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
