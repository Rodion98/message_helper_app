import 'package:flutter/material.dart';
import 'package:message_helper_project/core/recources/app_typography.dart';
import 'package:message_helper_project/core/theme/switcher_theme.dart';

import '../recources/design_colors.dart';

extension TypographyExtension on BuildContext {
  AppTypography get typography => Theme.of(this).extension<AppTypography>()!;
}

extension DesignColorsExt on BuildContext {
  DesignColors get designColors => Theme.of(this).extension<DesignColors>()!;
}

extension SwitchExt on BuildContext {
  SwitcherTheme get switchTheme => Theme.of(this).extension<SwitcherTheme>()!;
}
