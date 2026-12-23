import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';

/// The square app mark behind the favicon and web icons.
///
/// The PNGs are generated from this widget by `test/brand_assets_test.dart`.
class BrandMark extends StatelessWidget {
  /// Creates a mark [size] logical pixels square.
  const BrandMark({required this.size, this.maskable = false, super.key});

  /// Width and height.
  final double size;

  /// Full bleed, with the letter kept inside the maskable safe zone, so a
  /// launcher may crop it to any shape.
  final bool maskable;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: context.foColors.primary,
          borderRadius:
              maskable ? BorderRadius.zero : BorderRadius.circular(size * 0.22),
        ),
        child: Center(
          child: Text(
            'F',
            textHeightBehavior: const TextHeightBehavior(
              leadingDistribution: TextLeadingDistribution.even,
            ),
            style: context.foText.title.copyWith(
              color: context.foColors.primaryFg,
              fontSize: size * (maskable ? 0.48 : 0.66),
              height: 1,
              // The mark may sit outside a Material, whose fallback underlines.
              decoration: TextDecoration.none,
            ),
          ),
        ),
      ),
    );
  }
}
