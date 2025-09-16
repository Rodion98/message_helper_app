import 'package:flutter/material.dart';

@immutable
class DesignColors extends ThemeExtension<DesignColors> {
  final Color stateDisabled;
  final Color stateDanger;
  final Color statePositive;
  final Color accentPrimary;
  final Color darkOnsurface;
  final Color darkOnsurface3;
  final Color onSurfase1;
  final Color textIconInverse;
  final Color textIconDefault;
  final Color darkSurface;
  final Color dividerColor;
  final Color onsurface4;
  final Color orange;
  final Color blue;

  const DesignColors({
    required this.stateDisabled,
    required this.stateDanger,
    required this.statePositive,
    required this.accentPrimary,
    required this.onSurfase1,
    required this.darkOnsurface,
    required this.darkOnsurface3,
    required this.textIconInverse,
    required this.textIconDefault,
    required this.darkSurface,
    required this.dividerColor,
    required this.onsurface4,
    required this.orange,
    required this.blue,
  });

  @override
  DesignColors copyWith({
    Color? stateDisabled,
    Color? stateDanger,
    Color? statePositive,
    Color? accentPrimary,
    Color? onSurfase1,
    Color? textIconInverse,
    Color? textIconDefault,
    Color? darkSurface,
    Color? darkSurface3,
    Color? dividerColor,
    Color? onsurface4,
    Color? orange,
    Color? blue,
  }) {
    return DesignColors(
      stateDisabled: stateDisabled ?? this.stateDisabled,
      stateDanger: stateDanger ?? this.stateDanger,
      statePositive: statePositive ?? this.statePositive,
      accentPrimary: accentPrimary ?? this.accentPrimary,
      darkOnsurface: darkOnsurface ?? this.darkOnsurface,
      darkOnsurface3: darkOnsurface3 ?? this.darkOnsurface3,
      onSurfase1: onSurfase1 ?? this.onSurfase1,
      textIconInverse: textIconInverse ?? this.textIconInverse,
      textIconDefault: textIconDefault ?? this.textIconDefault,
      darkSurface: darkSurface ?? this.darkSurface,
      dividerColor: dividerColor ?? this.dividerColor,
      onsurface4: onsurface4 ?? this.onsurface4,
      orange: orange ?? this.orange,
      blue: blue ?? this.blue,
    );
  }

  @override
  DesignColors lerp(ThemeExtension<DesignColors>? other, double t) {
    if (other is! DesignColors) return this;

    return DesignColors(
      stateDisabled: Color.lerp(stateDisabled, other.stateDisabled, t)!,
      stateDanger: Color.lerp(stateDanger, other.stateDanger, t)!,
      statePositive: Color.lerp(statePositive, other.statePositive, t)!,
      accentPrimary: Color.lerp(accentPrimary, other.accentPrimary, t)!,
      darkOnsurface: Color.lerp(darkOnsurface, other.darkOnsurface, t)!,
      darkOnsurface3: Color.lerp(darkOnsurface3, other.darkOnsurface3, t)!,
      onSurfase1: Color.lerp(onSurfase1, other.onSurfase1, t)!,
      textIconInverse: Color.lerp(textIconInverse, other.textIconInverse, t)!,
      textIconDefault: Color.lerp(textIconDefault, other.textIconDefault, t)!,
      darkSurface: Color.lerp(darkSurface, other.darkSurface, t)!,
      dividerColor: Color.lerp(dividerColor, other.dividerColor, t)!,
      onsurface4: Color.lerp(onsurface4, other.onsurface4, t)!,
      orange: Color.lerp(orange, other.orange, t)!,
      blue: Color.lerp(blue, other.blue, t)!,
    );
  }

  static const DesignColors dark = DesignColors(
    stateDisabled: Color(0xffD1D5DB),
    stateDanger: Color(0xffEF4444),
    statePositive: Color(0xff10B981),
    accentPrimary: Color(0xffD8FD53),
    darkOnsurface: Color(0xff242428),
    darkOnsurface3: Color(0xff2A292F),
    onSurfase1: Color(0xffD1D5DB),

    textIconInverse: Color(0xffF8FAFC),
    textIconDefault: Color(0xff28282C),
    darkSurface: Color(0xff27272A),
    dividerColor: Color(0xff3F3F46),
    onsurface4: Color(0xFF393939),
    orange: Color(0xFFFFCB14),
    blue: Color(0xFF2563EB),
  );

  static const DesignColors light = DesignColors(
    stateDisabled: Color(0xffD1D5DB),
    stateDanger: Color(0xffEF4444),
    statePositive: Color(0xff10B981),
    accentPrimary: Color(0xffD8FD53),
    darkOnsurface: Color(0xffF5F4F6),
    darkOnsurface3: Color(0xff2A292F),
    onSurfase1: Color(0xffF5F4F6),
    textIconInverse: Color(0xff989898),
    textIconDefault: Color(0xff989898),
    darkSurface: Color(0xffE2E8F0),
    dividerColor: Color(0xffF5F4F6),
    onsurface4: Color(0xFFFFFFFF),
    orange: Color(0xFFFFCB14),
    blue: Color(0xFF2563EB),
  );
}
