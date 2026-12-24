import 'package:flutter/material.dart';
import 'package:widgetbook/widgetbook.dart';

import 'accessibility.dart';
import 'choosing_component.dart';
import 'design_rules.dart';
import 'getting_started.dart';
import 'introduction.dart';

/// The guide pages, in reading order.
///
/// Built by hand rather than annotated: generated entries are named after a
/// type and sorted alphabetically, and these need prose names in this order.
final WidgetbookFolder guidesFolder = WidgetbookFolder(
  name: '00 Guides',
  children: <WidgetbookNode>[
    _guide('Introduction', const IntroductionGuide()),
    _guide('Getting started', const GettingStartedGuide()),
    _guide('Design rules', const DesignRulesGuide()),
    _guide('Choosing a component', const ChoosingComponentGuide()),
    _guide('Accessibility', const AccessibilityGuide()),
  ],
);

WidgetbookComponent _guide(String name, Widget page) => WidgetbookComponent(
      name: name,
      useCases: <WidgetbookUseCase>[
        WidgetbookUseCase(name: name, builder: (BuildContext context) => page),
      ],
    );
