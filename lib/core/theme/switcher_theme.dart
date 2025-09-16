import 'package:flutter/material.dart';

@immutable
class SwitcherTheme extends ThemeExtension<SwitcherTheme> {
  final Color backgroundColorOn;
  final Color backgroundColorOff;
  final Color iconColorOn;
  final Color iconColorOff;

  const SwitcherTheme({
    required this.backgroundColorOn,
    required this.backgroundColorOff,
    required this.iconColorOn,
    required this.iconColorOff,
  });

  @override
  SwitcherTheme copyWith({
    Color? backgroundColorOn,
    Color? backgroundColorOff,
    Color? iconColorOn,
    Color? iconColorOff,
  }) {
    return SwitcherTheme(
      backgroundColorOn: backgroundColorOn ?? this.backgroundColorOn,
      backgroundColorOff: backgroundColorOff ?? this.backgroundColorOff,
      iconColorOn: iconColorOn ?? this.iconColorOn,
      iconColorOff: iconColorOff ?? this.iconColorOff,
    );
  }

  @override
  SwitcherTheme lerp(ThemeExtension<SwitcherTheme>? other, double t) {
    if (other is! SwitcherTheme) return this;
    return SwitcherTheme(
      backgroundColorOn:
          Color.lerp(backgroundColorOn, other.backgroundColorOn, t)!,
      backgroundColorOff:
          Color.lerp(backgroundColorOff, other.backgroundColorOff, t)!,
      iconColorOn: Color.lerp(iconColorOn, other.iconColorOn, t)!,
      iconColorOff: Color.lerp(iconColorOff, other.iconColorOff, t)!,
    );
  }

  static const SwitcherTheme dark = SwitcherTheme(
    backgroundColorOn: Color(0xff2B292E),
    backgroundColorOff: Color(0xff505053),
    iconColorOn: Color(0xffFAFAFA),
    iconColorOff: Color(0xffD0D0D0),
  );
}
