   // lib/screens/beneficiary/my_beneficiary_screen.dart
import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_button.dart';

import '../../data/models/beneficiary_model.dart';
import '../../data/mock/mock_beneficiary_repository.dart';
import 'edit_beneficiary_screen.dart';

/// Displays the current user's list of beneficiaries (editable).
class MyBeneficiaryScreen extends StatefulWidget {

  const MyBeneficiaryScreen({Key? key})
      : super(key: key);

  @override
  State<MyBeneficiaryScreen> createState() => _MyBeneficiaryScreenState();
}

class _MyBeneficiaryScreenState extends State<MyBeneficiaryScreen> {
  final MockBeneficiaryRepository _repo = MockBeneficiaryRepository();
  List<BeneficiaryModel> _beneficiaries = [];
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
        _loading = false;
      });
    }
  }

  Future<void> _deleteBeneficiary(String id) async {
    await _repo.deleteBeneficiary(id);
    if (!mounted) return;
    setState(() {
      _beneficiaries.removeWhere((b) => b.id == id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Beneficiary deleted')),
    );
  }

  Future<void> _editBeneficiary(BeneficiaryModel beneficiary) async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => EditBeneficiaryScreen(beneficiary: beneficiary),
      ),
    );

    if (result != null && result is BeneficiaryModel) {
      final idx = _beneficiaries.indexWhere((b) => b.id == result.id);
      if (idx != -1) {
        setState(() => _beneficiaries[idx] = result);
      } else {
        setState(() => _beneficiaries.add(result));
      }
    }
  }

  void _confirmDelete(BeneficiaryModel b) {
    showDialog<void>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete beneficiary'),
        content: Text('Are you sure you want to delete ${b.fullName}?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
              if (b.id != null) _deleteBeneficiary(b.id!);
            },
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'MY BENEFICIARY', showBackButton: false),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : Column(
                children: [
                  Expanded(
                    child: _beneficiaries.isEmpty
                        ? const Center(child: Text('No beneficiaries found'))
                        : ListView.separated(
                            itemCount: _beneficiaries.length,
                            separatorBuilder: (_, __) =>
                                const SizedBox(height: 12),
                            itemBuilder: (context, index) {
                              final b = _beneficiaries[index];
                              return Container(
                                margin: EdgeInsets.zero,
                                decoration: BoxDecoration(
                                  color: AppColors.cardBackground,
                                  borderRadius: BorderRadius.circular(5),
                                  border: Border.all(color: AppColors.divider),
                                ),
                                child: ListTile(
                                  title: Text('${b.firstName} ${b.lastName}'),
                                  subtitle: Text(b.relationship),
                                  contentPadding: const EdgeInsets.symmetric(
                                      horizontal: 16, vertical: 8),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      IconButton(
                                        icon: const Icon(Icons.edit),
                                        color: AppColors.primaryBlue,
                                        onPressed: () => _editBeneficiary(b),
                                      ),
                                      IconButton(
                                        icon: const Icon(Icons.delete_outline),
                                        color: Colors.redAccent,
                                        onPressed: () => _confirmDelete(b),
                                      ),
                                    ],
                                  ),
                                  onTap: () => _editBeneficiary(b),
                                ),
                              );
                            },
                          ),
                  ),

                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: CustomButton(
                      text: 'New Beneficiary',
                      hasShadow: true,
                      isOutlined: false,
                      backgroundColor: AppColors.backgroundDark,
                      textColor: AppColors.primaryBlue,
                      icon: Icon(Icons.add_circle_outline,
                          color: AppColors.primaryBlue, size: 20),
                      onPressed: () {
                        Navigator.pushNamed(context, AppRouter.newBeneficiary)
                            .then((_) => _loadBeneficiaries());
                      },
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}