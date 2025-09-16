import 'package:flutter/material.dart';
import 'package:message_helper_project/core/recources/dimensions.dart';
import 'package:message_helper_project/core/theme/theme_extensions.dart';

class AppBaseCard extends StatelessWidget {
  final Widget? child;
  final double? height;
  final double? width;
  final Color? borderColor;
  final EdgeInsets? padding;
  const AppBaseCard({
    super.key,
    this.child,
    this.width,
    this.height,
    this.borderColor,
    this.padding = const EdgeInsets.all(Dimensions.unit2),
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: width ?? double.infinity,
      padding: padding,
      decoration: BoxDecoration(
        color: context.designColors.onSurfase1,
        border: Border.all(
          color: borderColor ?? context.designColors.onSurfase1,
        ),
        borderRadius: BorderRadius.circular(Dimensions.unit2),
      ),
      child: child,
    );
  }
}
