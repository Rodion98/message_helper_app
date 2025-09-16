import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:message_helper_project/core/theme/theme_extensions.dart';

class AppTextFormField extends StatelessWidget {
  final String? labelText;
  final TextEditingController controller;
  final TextInputType? keyboardType;
  final bool? obscureText;
  final TextInputAction? inputAction;
  final String? Function(String?)? validator;
  final void Function(String)? onChanged;
  final List<TextInputFormatter>? inputFormatter;
  final void Function()? onTap;
  final VoidCallback? onSuffixPressed;
  final bool readOnly;

  const AppTextFormField({
    required this.controller,
    this.labelText,
    this.validator,
    this.onChanged,
    this.inputAction,
    this.keyboardType,
    this.obscureText,
    this.inputFormatter,
    this.onTap,
    this.readOnly = false,
    this.onSuffixPressed,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<TextEditingValue>(
      valueListenable: controller,
      builder: (context, value, child) {
        return TextFormField(
          onTap: onTap,
          readOnly: readOnly,
          keyboardType: keyboardType,
          textInputAction: inputAction,
          controller: controller,
          onChanged: onChanged,
          validator: validator,
          obscuringCharacter: '•',
          obscureText: obscureText ?? false,
          style: context.typography.bodyMedium.copyWith(
            color: context.designColors.textIconInverse,
          ),
          inputFormatters: inputFormatter,
          decoration: InputDecoration(
            labelText: labelText,
            suffixIcon:
                value.text.isEmpty
                    ? null
                    : IconButton(
                      onPressed: () {
                        onSuffixPressed?.call();
                        controller.clear();
                      },
                      icon: const Icon(Icons.clear),
                    ),
          ),
        );
      },
    );
  }
}
