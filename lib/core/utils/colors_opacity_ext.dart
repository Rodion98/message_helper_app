import 'dart:ui';

extension ColorOpacityPercentExtension on Color {
  Color newOpacity(int percent) {
    assert(percent >= 0 && percent <= 100, 'Процент должен быть от 0 до 100');
    final alpha = (255 * (percent / 100)).round();
    return withAlpha(alpha);
  }

  Color o(int percent) => newOpacity(percent);
}
