import 'package:flutter/material.dart';

@immutable
class AppTypography extends ThemeExtension<AppTypography> {
  // Headings – Unbounded
  final TextStyle headingLarge;
  final TextStyle headingMedium;
  final TextStyle headingSmall;
  final TextStyle headingSmallBold;
  final TextStyle headingXSmall;
  final TextStyle headingXSmallBold;

  // Body – Manrope
  final TextStyle bodyXLarge;
  final TextStyle bodyXLargeBold;
  final TextStyle bodyLarge;
  final TextStyle bodyLargeBold;
  final TextStyle bodyMedium;
  final TextStyle bodyMediumBold;
  final TextStyle bodySmall;
  final TextStyle bodySmallBold;
  final TextStyle caption;
  final TextStyle captionBold;

  // Description – Manrope
  final TextStyle description;
  final TextStyle descriptionBold;
  final TextStyle descriptionLarge;

  const AppTypography({
    required this.headingLarge,
    required this.headingMedium,
    required this.headingSmall,
    required this.headingSmallBold,
    required this.headingXSmall,
    required this.headingXSmallBold,
    required this.bodyXLarge,
    required this.bodyXLargeBold,
    required this.bodyLarge,
    required this.bodyLargeBold,
    required this.bodyMedium,
    required this.bodyMediumBold,
    required this.bodySmall,
    required this.bodySmallBold,
    required this.caption,
    required this.captionBold,
    required this.description,
    required this.descriptionBold,
    required this.descriptionLarge,
  });

  @override
  AppTypography copyWith({
    TextStyle? headingLarge,
    TextStyle? headingMedium,
    TextStyle? headingSmall,
    TextStyle? headingSmallBold,
    TextStyle? headingXSmall,
    TextStyle? headingXSmallBold,
    TextStyle? bodyXLarge,
    TextStyle? bodyXLargeBold,
    TextStyle? bodyLarge,
    TextStyle? bodyLargeBold,
    TextStyle? bodyMedium,
    TextStyle? bodyMediumBold,
    TextStyle? bodySmall,
    TextStyle? bodySmallBold,
    TextStyle? caption,
    TextStyle? captionBold,
    TextStyle? description,
    TextStyle? descriptionBold,
    TextStyle? descriptionLarge,
  }) {
    return AppTypography(
      headingLarge: headingLarge ?? this.headingLarge,
      headingMedium: headingMedium ?? this.headingMedium,
      headingSmall: headingSmall ?? this.headingSmall,
      headingSmallBold: headingSmallBold ?? this.headingSmallBold,
      headingXSmall: headingXSmall ?? this.headingXSmall,
      headingXSmallBold: headingXSmallBold ?? this.headingXSmallBold,
      bodyXLarge: bodyXLarge ?? this.bodyXLarge,
      bodyXLargeBold: bodyXLargeBold ?? this.bodyXLargeBold,
      bodyLarge: bodyLarge ?? this.bodyLarge,
      bodyLargeBold: bodyLargeBold ?? this.bodyLargeBold,
      bodyMedium: bodyMedium ?? this.bodyMedium,
      bodyMediumBold: bodyMediumBold ?? this.bodyMediumBold,
      bodySmall: bodySmall ?? this.bodySmall,
      bodySmallBold: bodySmallBold ?? this.bodySmallBold,
      caption: caption ?? this.caption,
      captionBold: captionBold ?? this.captionBold,
      description: description ?? this.description,
      descriptionBold: descriptionBold ?? this.descriptionBold,
      descriptionLarge: descriptionLarge ?? this.descriptionLarge,
    );
  }

  @override
  AppTypography lerp(covariant AppTypography? other, double t) {
    if (other == null) return this;

    return AppTypography(
      headingLarge: TextStyle.lerp(headingLarge, other.headingLarge, t)!,
      headingMedium: TextStyle.lerp(headingMedium, other.headingMedium, t)!,
      headingSmall: TextStyle.lerp(headingSmall, other.headingSmall, t)!,
      headingSmallBold:
          TextStyle.lerp(headingSmallBold, other.headingSmallBold, t)!,
      headingXSmall: TextStyle.lerp(headingXSmall, other.headingXSmall, t)!,
      headingXSmallBold:
          TextStyle.lerp(headingXSmallBold, other.headingXSmallBold, t)!,
      bodyXLarge: TextStyle.lerp(bodyXLarge, other.bodyXLarge, t)!,
      bodyXLargeBold: TextStyle.lerp(bodyXLargeBold, other.bodyXLargeBold, t)!,
      bodyLarge: TextStyle.lerp(bodyLarge, other.bodyLarge, t)!,
      bodyLargeBold: TextStyle.lerp(bodyLargeBold, other.bodyLargeBold, t)!,
      bodyMedium: TextStyle.lerp(bodyMedium, other.bodyMedium, t)!,
      bodyMediumBold: TextStyle.lerp(bodyMediumBold, other.bodyMediumBold, t)!,
      bodySmall: TextStyle.lerp(bodySmall, other.bodySmall, t)!,
      bodySmallBold: TextStyle.lerp(bodySmallBold, other.bodySmallBold, t)!,
      caption: TextStyle.lerp(caption, other.caption, t)!,
      captionBold: TextStyle.lerp(captionBold, other.captionBold, t)!,
      description: TextStyle.lerp(description, other.description, t)!,
      descriptionBold:
          TextStyle.lerp(descriptionBold, other.descriptionBold, t)!,
      descriptionLarge:
          TextStyle.lerp(descriptionLarge, other.descriptionLarge, t)!,
    );
  }

  static AppTypography dark = const AppTypography(
    headingLarge: TextStyle(
      fontFamily: 'Unbounded',
      fontSize: 22,
      height: 34 / 22,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    headingMedium: TextStyle(
      fontFamily: 'Unbounded',
      fontSize: 16,
      height: 24 / 16,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    headingSmall: TextStyle(
      fontFamily: 'Unbounded',
      fontSize: 14,
      height: 22 / 14,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    headingSmallBold: TextStyle(
      fontFamily: 'Unbounded',
      fontSize: 14,
      height: 22 / 14,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    headingXSmall: TextStyle(
      fontFamily: 'Unbounded',
      fontSize: 13,
      height: 20 / 13,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    headingXSmallBold: TextStyle(
      fontFamily: 'Unbounded',
      fontSize: 13,
      height: 20 / 13,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    bodyXLarge: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 24,
      height: 36 / 24,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    bodyXLargeBold: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 24,
      height: 36 / 24,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    bodyLarge: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 14,
      height: 22 / 14,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w400,
    ),
    bodyLargeBold: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 14,
      height: 18 / 14,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    bodyMedium: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 13,
      height: 20 / 13,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w400,
    ),
    bodyMediumBold: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 13,
      height: 20 / 13,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    bodySmall: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 12,
      height: 18 / 12,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w400,
    ),
    bodySmallBold: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 12,
      height: 18 / 12,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    caption: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 11,
      height: 16 / 11,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    captionBold: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 11,
      height: 18 / 11,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    description: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 11,
      height: 16 / 11,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w500,
    ),
    descriptionBold: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 11,
      height: 16 / 11,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w600,
    ),
    descriptionLarge: TextStyle(
      fontFamily: 'Manrope',
      fontSize: 12,
      height: 18 / 12,
      color: Color(0xffF8FAFC),
      fontWeight: FontWeight.w400,
    ),
  );
}
