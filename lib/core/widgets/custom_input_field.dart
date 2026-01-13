import 'package:tech_nest_admin/core/theme/app_colors.dart';
import 'package:tech_nest_admin/core/theme/app_text_styles.dart';
import 'package:flutter/material.dart';

class CustomInputField extends StatefulWidget {
  const CustomInputField({
    super.key,
    required this.controller,
    this.lable,
    required this.hint,
    required this.keyboardType,
    this.isPassword = false,
    this.validator,
  });

  final TextEditingController controller;
  final String? lable;
  final String hint;
  final bool isPassword;
  final TextInputType keyboardType;
  final String? Function(String? value)? validator;

  @override
  State<CustomInputField> createState() => _CustomInputFieldState();
}

class _CustomInputFieldState extends State<CustomInputField> {
  bool _isObscure = true;
  bool _hasText = false;

  @override
  void initState() {
    super.initState();

    widget.controller.addListener(() {
      final hasText = widget.controller.text.isNotEmpty;
      if (hasText != _hasText) {
        _hasText = hasText;
        setState(() {});
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (widget.lable != null) ...[
          const SizedBox(height: 18),
          Text(widget.lable!, style: AppTextStyles.lable),
          const SizedBox(height: 4),
        ],
        TextFormField(
          errorBuilder: _errorBuilder,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          controller: widget.controller,
          cursorColor: AppColors.primary,
          cursorErrorColor: AppColors.primary,
          keyboardType: widget.keyboardType,
          obscureText: widget.isPassword ? _isObscure : false,
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: AppTextStyles.hintStyle,
            suffixIcon: widget.isPassword && _hasText
                ? _passwordVisibility()
                : null,
          ),
          validator: widget.validator,
        ),
      ],
    );
  }

  IconButton _passwordVisibility() {
    return IconButton(
      onPressed: () {
        _isObscure = !_isObscure;
        setState(() {});
      },
      icon: Icon(
        _isObscure ? Icons.visibility_off_outlined : Icons.visibility_outlined,
        color: AppColors.eye,
      ),
    );
  }

  Row _errorBuilder(BuildContext context, String errorText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(Icons.error_outline, size: 16, color: AppColors.error),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            errorText,
            style: TextStyle(color: AppColors.error, fontSize: 12),
          ),
        ),
      ],
    );
  }
}
