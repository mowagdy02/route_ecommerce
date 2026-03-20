import 'package:flutter/material.dart';
import '../../../core/utils/app_styles.dart';

class AppTextField extends StatelessWidget {

  final String hint;
  final String label;
  final bool obscureText;
  final Widget? suffixIcon;
  final TextEditingController controller;
  final String? Function(String?)? validator;

  const AppTextField({
    super.key,
    required this.hint,
    required this.label,
    required this.controller,
    this.validator,
    this.obscureText = false,
    this.suffixIcon,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [

        Text(
          label,
          style: AppStyles.medium16White,
        ),

        const SizedBox(height: 8),

        TextFormField(
          controller: controller,
          validator: validator,
          obscureText: obscureText,

          decoration: InputDecoration(

            hintText: hint,
            hintStyle: AppStyles.light14HintText,

            suffixIcon: suffixIcon,

            filled: true,
            fillColor: Colors.grey.shade200,

            contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 16),

            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}