  // lib/screens/assets/select_asset_beneficiary_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';

import '../../data/models/beneficiary_model.dart';
import '../../data/mock/mock_beneficiary_repository.dart';

/// Displays the current user's list of beneficiaries for selection.
class SelectAssetBeneficiaryScreen extends StatefulWidget {
  const SelectAssetBeneficiaryScreen({Key? key}) : super(key: key);

  @override
  State<SelectAssetBeneficiaryScreen> createState() =>
      _SelectAssetBeneficiaryScreenState();
}

class _SelectAssetBeneficiaryScreenState
    extends State<SelectAssetBeneficiaryScreen> {
  final MockBeneficiaryRepository _repo = MockBeneficiaryRepository();
  List<BeneficiaryModel> _beneficiaries = [];
  final Map<String, bool> _selected = {};
  bool _loading = true;

  @override
  void initState() {
    super.initState();
    _loadBeneficiaries();
  }

  Future<void> _loadBeneficiaries() async {
    setState(() => _loading = true);
    final list = await _repo.getBeneficiaries();
    if (mounted) {
      setState(() {
        _beneficiaries = List.from(list);
        _selected.clear();
        for (final b in _beneficiaries) {
          _selected[b.id ?? b.fullName] = false;
        }
        _loading = false;
      });
    }
  }

  void _toggleSelection(String key, bool? value) {
    if (value == null) return;
    setState(() => _selected[key] = value);
  }

  List<BeneficiaryModel> get _selectedBeneficiaries {
    return _beneficiaries
        .where((b) => _selected[b.id ?? b.fullName] ?? false)
        .toList();
  }

  void _saveSelection() {
    final selected = _selectedBeneficiaries;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('${selected.length} beneficiary(ies) selected')),
    );
    Navigator.of(context).pop(selected);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Select Beneficiary',
        style: AppBarStyle.transparent,
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  // Beneficiary list with checkboxes
                  Expanded(
                    child: _beneficiaries.isEmpty
                        ? const Center(child: Text('No beneficiaries found'))
                        : ListView.separated(
                            itemCount: _beneficiaries.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final b = _beneficiaries[index];
                              final key = b.id ?? b.fullName;
                              final value = _selected[key] ?? false;
                              return Container(
                                decoration: BoxDecoration(
                                  color: AppColors.cardBackground,
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: AppColors.divider),
                                ),
                                child: CheckboxListTile(
                                  value: value,
                                  onChanged: (v) => _toggleSelection(key, v),
                                  title: Text('${b.firstName} ${b.lastName}'),
                                  subtitle: Text(b.relationship),
                                  controlAffinity:
                                      ListTileControlAffinity.leading,
                                  activeColor: AppColors.primaryBlue,
                                ),
                              );
                            },
                          ),
                  ),
                  const SizedBox(height: 20),

                  // Actions — vertical layout
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      SizedBox(
                        height: 48,
                        child: CustomButton(
                          text: 'New Beneficiary',
                          hasShadow: true,
                          isOutlined: false, // filled secondary
                          backgroundColor: AppColors.backgroundDark,
                          textColor: AppColors.primaryBlue,
                          icon: Icon(Icons.add_circle_outline,
                              color: AppColors.primaryBlue, size: 20),
                          onPressed: () {
                            Navigator.pushNamed(
                                    context, AppRouter.addAssetBeneficiary)
                                .then((_) => _loadBeneficiaries());
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      SizedBox(
                        height: 48,
                        child: CustomButton(
                          text: 'Save',
                          hasShadow: true,
                          backgroundColor: AppColors.primaryBlue,
                          onPressed:
                              _selectedBeneficiaries.isNotEmpty ? _saveSelection : null,
                        ),
                      ),
                      const SizedBox(height: 10),
                    ],
                  ),
                ],
              ),
      ),
    );
  }
}  
        
                 