import 'package:flutter/material.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/routing/app_router.dart';
import '../../widgets/custom_button.dart';
import '../../widgets/custom_text_field.dart';

import '../../widgets/custom_app_bar.dart';

class AddPersonalDebtScreen extends StatefulWidget {
  const AddPersonalDebtScreen({Key? key}) : super(key: key);

  @override
  _AddPersonalDebtScreenState createState() => _AddPersonalDebtScreenState();
}

class _AddPersonalDebtScreenState extends State<AddPersonalDebtScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _descriptionController = TextEditingController();
  String? _selectedDebtType;
  bool _isTypeDropdownOpen = false;

  final List<String> _debtTypes = [
    'قضاء صيام',
    'كفارة حلف',
    'اشتراك جمعيه',
    'زكاة ذهب',
    'أخرى',
  ];

  @override
  void dispose() {
    _nameController.dispose();
    _descriptionController.dispose();
    super.dispose();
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
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 10),
                  Text(
                    'Add Personal Debt',
                    style: AppTextStyles.heading2.copyWith(
                      color: AppColors.primaryBlue,
                      fontWeight: FontWeight.bold,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 30),

                  // Dropdown for Debt Type
                  _buildDropdown(),

                  const SizedBox(height: 20),

                  // Name Field
                  CustomTextField(
                    label: 'Name',
                    controller: _nameController,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),

                  const SizedBox(height: 20),

                  // Description Field
                  CustomTextField(
                    label: 'Description',
                    maxLines: 3,
                    controller: _descriptionController,
                    validator: (v) =>
                        (v == null || v.trim().isEmpty) ? 'Required' : null,
                  ),

                  const SizedBox(height: 30),

                  // Upload Area (Optional)
                  _buildUploadArea(),

                  const SizedBox(height: 30),

                  const SizedBox(height: 40),

                  // Save button
                  SizedBox(
                    width: 180,
                    child: CustomButton(
                      text: 'save',
                      backgroundColor: AppColors.primaryBlue,
                      onPressed: () {
                        if (_formKey.currentState!.validate() &&
                            _selectedDebtType != null) {
                          Navigator.pushNamed(context, AppRouter.assetAction,
                              arguments: true);
                        } else {
                          ScaffoldMessenger.of(context).showSnackBar(
                            const SnackBar(
                                content: Text(
                                    'Please select Category and fill all required fields.')),
                          );
                        }
                      },
                    ),
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),
        ));
  }

  Widget _buildDropdown() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            setState(() {
              _isTypeDropdownOpen = !_isTypeDropdownOpen;
            });
          },
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 15),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.divider),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  _selectedDebtType ?? 'Category',
                  style: TextStyle(
                    color: _selectedDebtType != null
                        ? AppColors.textPrimary
                        : Colors.grey.shade600,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Icon(
                  _isTypeDropdownOpen
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: AppColors.textPrimary,
                ),
              ],
            ),
          ),
        ),
        if (_isTypeDropdownOpen)
          Container(
            margin: const EdgeInsets.only(top: 8),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.divider),
            ),
            child: Column(
              children: _debtTypes.map((type) {
                return InkWell(
                  onTap: () {
                    setState(() {
                      _selectedDebtType = type;
                      _isTypeDropdownOpen = false;
                    });
                  },
                  child: Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                        horizontal: 20, vertical: 12),
                    decoration: BoxDecoration(
                      border: Border(
                          bottom: BorderSide(
                              color: AppColors.divider.withOpacity(0.5))),
                    ),
                    child: Text(
                      type,
                      style: const TextStyle(fontWeight: FontWeight.w500),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
      ],
    );
  }

  Widget _buildUploadArea() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.divider),
      ),
      child: CustomPaint(
        painter: DashedRectPainter(color: Colors.grey.shade400),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 20),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 10),
              const Icon(Icons.cloud_upload_outlined,
                  size: 48, color: Colors.grey),
              const SizedBox(height: 16),
              const Text(
                'Upload optional supporting document',
                style: TextStyle(fontWeight: FontWeight.w600, fontSize: 13),
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 16),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.shade300),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: const Text(
                  'Browse File',
                  style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 12,
                    color: Colors.black87,
                  ),
                ),
              ),
              const SizedBox(height: 10),
            ],
          ),
        ),
      ),
    );
  }
}

class DashedRectPainter extends CustomPainter {
  final Color color;
  DashedRectPainter({required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    const dashWidth = 8.0;
    const dashSpace = 6.0;

    double startX = 0;
    while (startX < size.width) {
      canvas.drawLine(Offset(startX, 0),
          Offset((startX + dashWidth).clamp(0, size.width), 0), paint);
      startX += dashWidth + dashSpace;
    }
    startX = 0;
    while (startX < size.width) {
      canvas.drawLine(
          Offset(startX, size.height),
          Offset((startX + dashWidth).clamp(0, size.width), size.height),
          paint);
      startX += dashWidth + dashSpace;
    }
    double startY = 0;
    while (startY < size.height) {
      canvas.drawLine(Offset(0, startY),
          Offset(0, (startY + dashWidth).clamp(0, size.height)), paint);
      startY += dashWidth + dashSpace;
    }
    startY = 0;
    while (startY < size.height) {
      canvas.drawLine(
          Offset(size.width, startY),
          Offset(size.width, (startY + dashWidth).clamp(0, size.height)),
          paint);
      startY += dashWidth + dashSpace;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
