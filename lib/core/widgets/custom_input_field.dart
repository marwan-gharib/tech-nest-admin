import 'package:flutter/material.dart';

class CustomInputField extends StatefulWidget {
  const CustomInputField({
    super.key,
    required this.controller,
    required this.lable,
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

  late final ThemeData theme;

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
    theme = Theme.of(context);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        TextFormField(
          errorBuilder: _errorBuilder,
          onTapOutside: (_) => FocusManager.instance.primaryFocus?.unfocus(),
          controller: widget.controller,
          cursorColor: theme.colorScheme.primary,
          cursorErrorColor: theme.colorScheme.primary,
          keyboardType: widget.keyboardType,
          maxLines: widget.isPassword ? 1 : null,
          obscureText: widget.isPassword ? _isObscure : false,
          decoration: InputDecoration(
            labelText: widget.lable,
            labelStyle: theme.textTheme.bodyMedium!.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
            hintText: widget.hint,
            hintStyle: theme.textTheme.bodyMedium!.copyWith(
              color: theme.colorScheme.onSecondary.withValues(alpha: 0.5),
            ),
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
        color: theme.colorScheme.onSurfaceVariant,
      ),
    );
  }

  Row _errorBuilder(BuildContext context, String errorText) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Icon(Icons.error_outline, size: 16, color: theme.colorScheme.error),
        const SizedBox(width: 6),
        Expanded(
          child: Text(
            errorText,
            style: theme.textTheme.bodyMedium!.copyWith(
              color: theme.colorScheme.error,
            ),
          ),
        ),
      ],
    );
  }
}
