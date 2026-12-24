import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';

import 'site_theme.dart';

/// The brand at the top of the navigation panel.
class SiteHeader extends StatelessWidget {
  /// Creates the header.
  const SiteHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: <Widget>[
        Text(siteTitle, style: context.foText.title),
        SizedBox(height: context.foSpacing.xs),
        Text(
          'figuredout_ui',
          style: context.foText.numeric.copyWith(
            color: context.foColors.fgMuted,
          ),
        ),
      ],
    );
  }
}
