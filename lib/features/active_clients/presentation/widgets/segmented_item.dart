import 'package:flutter/material.dart';
import 'package:message_helper_project/core/recources/app_colors.dart';
import 'package:message_helper_project/core/recources/export.dart';

class SegmentItem {
  final IconData icon;
  const SegmentItem({required this.icon});
}

/// Кастомный таббар с анимируемым индикатором на пол-ширины
class SegmentedTabBar extends StatefulWidget {
  final TabController controller;
  final List<SegmentItem> items;
  final double height;
  final double width;
  final double radius;
  final Color background;
  final Color aciveIndicatorColor;
  final Color archiveIndicatorColor;
  final Duration duration;
  final Curve curve;

  const SegmentedTabBar({
    required this.controller,
    required this.items,
    this.height = 40,
    this.width = 120,
    this.radius = Dimensions.unit3,
    this.background = const Color(0xFF3A3A3F),
    this.aciveIndicatorColor = AppColors.primary,
    this.archiveIndicatorColor = const Color(0xff10B981),
    this.duration = const Duration(milliseconds: 220),
    this.curve = Curves.easeOutCubic,
    super.key,
  }) : assert(items.length == 2, 'Для дизайна с картинки нужно ровно 2 таба');

  @override
  State<SegmentedTabBar> createState() => _SegmentedTabBarState();
}

class _SegmentedTabBarState extends State<SegmentedTabBar> {
  late int _index = widget.controller.index;

  @override
  void initState() {
    super.initState();
    widget.controller.addListener(_handleTabChange);
  }

  @override
  void didUpdateWidget(covariant SegmentedTabBar oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_handleTabChange);
      widget.controller.addListener(_handleTabChange);
      _index = widget.controller.index;
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_handleTabChange);
    super.dispose();
  }

  void _handleTabChange() {
    if (!mounted) return;
    if (_index != widget.controller.index) {
      setState(() => _index = widget.controller.index);
    }
  }

  @override
  Widget build(BuildContext context) {
    final half = widget.width / 2;
    // Радиусы для левой и правой половинок
    final leftRadius = BorderRadius.only(
      topLeft: Radius.circular(widget.radius),
      bottomLeft: Radius.circular(widget.radius),
    );
    final rightRadius = BorderRadius.only(
      topRight: Radius.circular(widget.radius),
      bottomRight: Radius.circular(widget.radius),
    );
    final animation = widget.controller.animation!;

    return SizedBox(
      height: widget.height,
      width: widget.width,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(widget.radius),
        child: Material(
          color: widget.background,
          child: AnimatedBuilder(
            animation: animation,
            builder: (_, __) {
              // value: 0 -> левый таб, 1 -> правый таб
              final v = animation.value.clamp(0.0, 1.0);

              // Плавный сдвиг индикатора
              final left = v * half;

              // Плавная смена цвета
              final color =
                  Color.lerp(
                    widget.aciveIndicatorColor,
                    widget.archiveIndicatorColor,
                    v,
                  )!;

              // Плавная морфология скруглений
              final radius = BorderRadius.lerp(leftRadius, rightRadius, v)!;

              return Stack(
                children: [
                  // Индикатор: синхронно двигаем и морфим
                  Positioned(
                    left: left,
                    top: 0,
                    bottom: 0,
                    width: half,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: color,
                        borderRadius: radius,
                      ),
                    ),
                  ),

                  // Тап-зоны и иконки
                  Row(
                    children: List.generate(widget.items.length, (i) {
                      final selected =
                          (i == 0 && v < 0.5) || (i == 1 && v >= 0.5);
                      return Expanded(
                        child: InkWell(
                          onTap: () => widget.controller.animateTo(i),
                          splashColor: Colors.transparent,
                          highlightColor: Colors.transparent,
                          child: Center(
                            child: AnimatedOpacity(
                              // лёгкий акцент активной иконки
                              duration: const Duration(milliseconds: 150),
                              opacity: selected ? 1.0 : 0.6,
                              child: Icon(
                                widget.items[i].icon,
                                color: Colors.white,
                                size: 26,
                              ),
                            ),
                          ),
                        ),
                      );
                    }),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
