import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_app_bar.dart';

class AssetActionScreen extends StatefulWidget {
  final bool isPersonalDebt;
  const AssetActionScreen({Key? key, this.isPersonalDebt = false})
      : super(key: key);

  @override
  _AssetActionScreenState createState() => _AssetActionScreenState();
}

class _AssetActionScreenState extends State<AssetActionScreen> {
  String? selectedAction;
  bool isDropdownOpen = false;

  late final List<String> actions;

  @override
  void initState() {
    super.initState();
    if (widget.isPersonalDebt) {
      actions = ['Transfer to Beneficiary'];
    } else {
      actions = [
        'Delete Asset',
        'Transfer to Beneficiary',
      ];
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.scaffoldBackground,
      appBar: const CustomAppBar(
        title: '',
        style: AppBarStyle.transparent,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              const SizedBox(height: 40),

              Text(
                'Choose the posthumous action',
                style: AppTextStyles.heading3
                    .copyWith(color: AppColors.primaryBlue),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 30),

              // Dropdown trigger
              GestureDetector(
                onTap: () {
                  setState(() {
                    isDropdownOpen = !isDropdownOpen;
                  });
                },
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        selectedAction ?? 'Action',
                        style: AppTextStyles.bodyLarge.copyWith(
                          fontWeight: FontWeight.w600,
                          color: AppColors.textPrimary,
                        ),
                      ),
                      Icon(
                        isDropdownOpen
                            ? Icons.keyboard_arrow_up
                            : Icons.keyboard_arrow_down,
                        color: AppColors.textPrimary,
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Dropdown options
              if (isDropdownOpen)
                ...actions.map((action) => _buildActionOption(action)).toList(),

              const Spacer(),

              // Save button
              Center(
                child: SizedBox(
                  width: 200,
                  child: CustomButton(
                    text: 'Save',
                    backgroundColor: AppColors.primaryBlue,
                    onPressed: selectedAction != null ? _onSave : null,
                  ),
                ),
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildActionOption(String title) {
    bool isSelected = selectedAction == title;
    // Map titles to descriptions
    final descriptions = {
      'Delete Asset':
          'This action will delete selected assets after death is confirmed.',
      'Transfer to Beneficiary':
          'This action will transfer selected assets to a designated beneficiary after death is confirmed.',
    };
    final String description = descriptions[title] ?? '';

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedAction = title;
          isDropdownOpen = false;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        width: double.infinity,
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        decoration: BoxDecoration(
          color: isSelected
              ? AppColors.primaryBlue.withOpacity(0.05)
              : Colors.white,
          borderRadius: BorderRadius.circular(8),
          border: isSelected ? Border.all(color: AppColors.primaryBlue) : null,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: AppTextStyles.bodyLarge.copyWith(
                fontWeight: FontWeight.w600,
                color: AppColors.textPrimary,
              ),
            ),
            if (description.isNotEmpty && isSelected) ...[
              const SizedBox(height: 6),
              Text(
                description,
                style: AppTextStyles.bodySmall,
              ),
            ],
          ],
        ),
      ),
    );
  }

  void _onSave() {
    if (selectedAction == 'Transfer to Beneficiary') {
      Navigator.pushNamed(context, AppRouter.selectAssetBeneficiary);
    } else {
      // Return to home or show success message
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
            content: Text('Asset saved and action recorded successfully!')),
      );
      Navigator.pushNamedAndRemoveUntil(
          context, AppRouter.home, (route) => false);
    }
  }
}
