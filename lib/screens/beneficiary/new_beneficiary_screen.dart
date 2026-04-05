import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../data/models/beneficiary_model.dart';

/// Form screen for adding a new beneficiary.
///
/// Includes National ID field and a dropdown for relationship selection.
class NewBeneficiaryScreen extends StatefulWidget {
  const NewBeneficiaryScreen({Key? key}) : super(key: key);

  @override
  State<NewBeneficiaryScreen> createState() => _NewBeneficiaryScreenState();
}

class _NewBeneficiaryScreenState extends State<NewBeneficiaryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();
  final _nationalIdController = TextEditingController();
  final _phoneController = TextEditingController();
  final _emailController = TextEditingController();
  final _otherRelationshipController = TextEditingController();
  bool _isLoading = false;

  String? _selectedRelationship;
  bool _showOtherField = false;

  static const List<String> _relationships = [
    'Father',
    'Mother',
    'Wife',
    'Husband',
    'Sister',
    'Brother',
    'Son',
    'Daughter',
    'Other',
  ];

  String? _validatePhone(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter phone number';
    // optionally add a phone regex here
    return null;
  }

  String? _validateEmail(String? v) {
    if (v == null || v.trim().isEmpty) return 'Please enter email';
    final email = v.trim();
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+').hasMatch(email))
      return 'Please enter a valid email';
    return null;
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _nationalIdController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _otherRelationshipController.dispose();
    super.dispose();
  }

  Future<void> _handleAdd() async {
    if (!_formKey.currentState!.validate()) return;

    if (_selectedRelationship == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please select a relationship')),
      );
      return;
    }

    setState(() => _isLoading = true);

    // TODO: Replace with beneficiary repository call
    await Future.delayed(const Duration(milliseconds: 500));

    if (!mounted) return;
    setState(() => _isLoading = false);

    Navigator.pop(context);
  }

  String get _finalRelationship {
    if (_selectedRelationship == 'Other') {
      return _otherRelationshipController.text.trim();
    }
    return _selectedRelationship ?? '';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'NEW BENEFICIARY'),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'New Beneficiary',
              style: TextStyle(
                color: AppColors.primaryBlue,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Expanded(
              child: SingleChildScrollView(
                child: Form(
                  key: _formKey,
                  child: Column(
                    children: [
                      // First name
                      CustomTextField(
                        label: 'First name',
                        controller: _firstNameController,
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      // Last name
                      CustomTextField(
                        label: 'Last name',
                        controller: _lastNameController,
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      // National ID
                      CustomTextField(
                        label: 'National ID',
                        controller: _nationalIdController,
                        keyboardType: TextInputType.number,
                        validator: (v) =>
                            (v == null || v.trim().isEmpty) ? 'Required' : null,
                      ),
                      // Phone
                      CustomTextField(
                        label: 'Phone number',
                        controller: _phoneController,
                        keyboardType: TextInputType.phone,
                        validator: _validatePhone,
                      ),
                      // Email
                      CustomTextField(
                        label: 'Email',
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        validator: _validateEmail,
                      ),

                      // Relationship dropdown
                      const SizedBox(height: 4),
                      _buildRelationshipDropdown(),

                      // "Other" text field
                      if (_showOtherField) ...[
                        const SizedBox(height: 8),
                        CustomTextField(
                          label: 'Specify relationship',
                          controller: _otherRelationshipController,
                          validator: (v) => (v == null || v.trim().isEmpty)
                              ? 'Please specify'
                              : null,
                        ),
                      ],

                      const SizedBox(height: 20),
                      CustomButton(
                        text: 'Add',
                        hasShadow: true,
                        isLoading: _isLoading,
                        backgroundColor: AppColors.primaryBlueDark,
                        onPressed: _handleAdd,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildRelationshipDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Relationship',
          style: TextStyle(
            fontSize: 13,
            color: AppColors.textHint,
            fontWeight: FontWeight.w500,
          ),
        ),
        const SizedBox(height: 6),
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: AppColors.inputBackground,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: AppColors.divider),
          ),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<String>(
              value: _selectedRelationship,
              hint: const Text(
                'Select relationship',
                style: TextStyle(color: AppColors.textHint, fontSize: 14),
              ),
              isExpanded: true,
              icon: const Icon(Icons.keyboard_arrow_down,
                  color: AppColors.textHint),
              items: _relationships.map((r) {
                return DropdownMenuItem(
                  value: r,
                  child: Text(r),
                );
              }).toList(),
              onChanged: (val) {
                setState(() {
                  _selectedRelationship = val;
                  _showOtherField = val == 'Other';
                  if (!_showOtherField) {
                    _otherRelationshipController.clear();
                  }
                });
              },
            ),
          ),
        ),
      ],
    );
  }
}
