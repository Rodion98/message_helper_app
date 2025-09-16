import 'package:flutter/material.dart';
import 'package:message_helper_project/core/theme/theme_extensions.dart';

class SecondaryButton extends StatelessWidget {
  final String title;
  final VoidCallback? onTap;
  const SecondaryButton({required this.title, this.onTap, super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 42,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: context.designColors.statePositive,
        ),
        onPressed: onTap,
        child: Text(title, style: context.typography.headingSmall),
      ),
    );
  }
}
