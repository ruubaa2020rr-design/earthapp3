import 'package:flutter/material.dart';
import '../../widgets/custom_app_bar.dart';
import '../../widgets/custom_text_field.dart';
import '../../widgets/custom_button.dart';
import '../../core/theme/app_colors.dart';
import '../../data/models/beneficiary_model.dart';
import '../../data/mock/mock_beneficiary_repository.dart';

/// Screen to edit an existing beneficiary (Save / Cancel).
class EditBeneficiaryScreen extends StatefulWidget {
  final BeneficiaryModel beneficiary;

  const EditBeneficiaryScreen({Key? key, required this.beneficiary})
      : super(key: key);

  @override
  State<EditBeneficiaryScreen> createState() => _EditBeneficiaryScreenState();
}

class _EditBeneficiaryScreenState extends State<EditBeneficiaryScreen> {
  final _formKey = GlobalKey<FormState>();
  late final TextEditingController _firstNameController;
  late final TextEditingController _lastNameController;
  late final TextEditingController _phoneController;
  late final TextEditingController _emailController;
  late final TextEditingController _relationshipController;

  final MockBeneficiaryRepository _repo = MockBeneficiaryRepository();
  bool _isSaving = false;

  @override
  void initState() {
    super.initState();
    final b = widget.beneficiary;
    _firstNameController = TextEditingController(text: b.firstName);
    _lastNameController = TextEditingController(text: b.lastName);
    _phoneController = TextEditingController(text: b.phone);
    _emailController = TextEditingController(text: b.email);
    _relationshipController = TextEditingController(text: b.relationship);
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _relationshipController.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;

    setState(() => _isSaving = true);

    final updated = widget.beneficiary.copyWith(
      firstName: _firstNameController.text.trim(),
      lastName: _lastNameController.text.trim(),
      phone: _phoneController.text.trim(),
      email: _emailController.text.trim(),
      relationship: _relationshipController.text.trim(),
    );

    // update via repository (mock)
    final result = await _repo.updateBeneficiary(updated);

    if (!mounted) return;
    setState(() => _isSaving = false);

    // Return updated beneficiary to caller
    Navigator.of(context).pop(result);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(title: 'Edit Beneficiary'),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              CustomTextField(
                label: 'First name',
                controller: _firstNameController,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              CustomTextField(
                label: 'Last name',
                controller: _lastNameController,
                validator: (v) =>
                    (v == null || v.trim().isEmpty) ? 'Required' : null,
              ),
              CustomTextField(
                label: 'Phone number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
              ),
              CustomTextField(
                label: 'Email',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              CustomTextField(
                label: 'Relationship',
                controller: _relationshipController,
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: CustomButton(
                      text: 'Cancel',
                      isOutlined: true,
                      onPressed: () => Navigator.of(context).pop(),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: CustomButton(
                      text: 'Save',
                      isLoading: _isSaving,
                      onPressed: _save,
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}