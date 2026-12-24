import 'package:figuredout_ui/figuredout_ui.dart';
import 'package:flutter/material.dart';

/// The README banner, drawn from the real components so it cannot drift from
/// them. It is not a use case, so it stays out of the sidebar;
/// `test/brand_assets_test.dart` renders it to `.github/assets/`.
///
/// Text sits on the left and a tilted collage of components on the right,
/// faded at its edges. All the data is made up.
class ReadmeHero extends StatelessWidget {
  /// Creates the banner.
  const ReadmeHero({super.key});

  /// The banner's fixed frame.
  static const Size size = Size(1280, 640);

  static const double _textWidth = 0.46;
  static const double _collageWidth = 0.62;

  static const List<String> _tags = <String>[
    'Flutter',
    'Light + dark',
    'Graphite',
    'WCAG AA',
    'Charts',
    'Forms',
    'MIT',
  ];

  @override
  Widget build(BuildContext context) {
    final FoSpacing spacing = context.foSpacing;

    return SizedBox.fromSize(
      size: size,
      child: Material(
        color: context.foColors.bg,
        child: Stack(
          children: <Widget>[
            Positioned(
              top: 0,
              right: 0,
              bottom: 0,
              width: size.width * _collageWidth,
              child: const ExcludeSemantics(child: _Collage()),
            ),
            Positioned(
              top: 0,
              left: 0,
              bottom: 0,
              width: size.width * _textWidth,
              child: Padding(
                padding: const EdgeInsets.only(left: 80),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Text('FIGUREDOUT_UI', style: context.foText.caption),
                    SizedBox(height: spacing.xl),
                    Text(
                      'FiguredOut UI',
                      style: context.foText.display.copyWith(
                        fontSize: 60,
                        fontWeight: FontWeight.w600,
                        letterSpacing: -1.5,
                        height: 1.05,
                      ),
                    ),
                    SizedBox(height: spacing.xl),
                    SizedBox(
                      width: 410,
                      child: Text(
                        'A tokenised Flutter component library for '
                        'data-heavy products.',
                        style: context.foText.subtitle.copyWith(
                          color: context.foColors.fgMuted,
                          fontSize: 20,
                          fontWeight: FontWeight.w400,
                          height: 1.4,
                        ),
                      ),
                    ),
                    SizedBox(height: spacing.xl),
                    SizedBox(
                      width: 410,
                      child: Wrap(
                        spacing: spacing.sm,
                        runSpacing: spacing.sm,
                        children: <Widget>[
                          for (final String tag in _tags) FoBadge(label: tag),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// Fades [child] out towards both ends of one axis.
class _EdgeFade extends StatelessWidget {
  const _EdgeFade({
    required this.begin,
    required this.end,
    required this.stops,
    required this.child,
  });

  final Alignment begin;
  final Alignment end;

  /// Where the fade-in ends and the fade-out starts.
  final (double, double) stops;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    // Only the alpha of a dstIn mask matters, so any opaque ink will do.
    final Color opaque = context.foColors.fg.withValues(alpha: 1);
    final Color clear = opaque.withValues(alpha: 0);

    return ShaderMask(
      blendMode: BlendMode.dstIn,
      shaderCallback: (Rect bounds) => LinearGradient(
        begin: begin,
        end: end,
        colors: <Color>[clear, opaque, opaque, clear],
        stops: <double>[0, stops.$1, stops.$2, 1],
      ).createShader(bounds),
      child: child,
    );
  }
}

class _Collage extends StatelessWidget {
  const _Collage();

  static const double _width = 940;
  static const double _perspective = 1800;

  static double _radians(double degrees) => degrees * 3.1415926535897932 / 180;

  @override
  Widget build(BuildContext context) {
    final Matrix4 tilt = Matrix4.identity()
      ..setEntry(3, 2, -1 / _perspective)
      ..rotateX(_radians(10))
      ..rotateY(_radians(-14))
      ..rotateZ(_radians(-4))
      // Uniform in x and y; z is flat, so it does not matter.
      ..multiply(Matrix4.diagonal3Values(0.8, 0.8, 1));

    return _EdgeFade(
      begin: Alignment.centerLeft,
      end: Alignment.centerRight,
      stops: const (0.16, 0.84),
      child: _EdgeFade(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        stops: const (0.14, 0.84),
        child: ClipRect(
          child: OverflowBox(
            alignment: Alignment.topLeft,
            minWidth: _width,
            maxWidth: _width,
            minHeight: 0,
            maxHeight: double.infinity,
            child: Transform.translate(
              offset: const Offset(56, 12),
              child: Transform(transform: tilt, child: const _Columns()),
            ),
          ),
        ),
      ),
    );
  }
}

class _Columns extends StatelessWidget {
  const _Columns();

  static const List<num> _orders = <num>[42, 48, 45, 57, 63, 61, 74, 82];

  @override
  Widget build(BuildContext context) {
    final double gap = context.foSpacing.lg;

    Widget column(double top, List<Widget> tiles) => Expanded(
          child: Padding(
            padding: EdgeInsets.only(top: top),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: <Widget>[
                for (final Widget tile in tiles) ...<Widget>[
                  tile,
                  SizedBox(height: gap),
                ],
              ],
            ),
          ),
        );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        column(0, const <Widget>[
          FoStatCard(
            label: 'Orders today',
            value: '12,480',
            note: '+12% on last week',
            trend: FoTrend.up,
            chart: FoSparkline(values: _orders, height: 44),
          ),
          FoCard(child: _Statuses()),
          FoCard(child: _Form()),
          FoStatCard(label: 'Pick rate', value: '96.2%'),
        ]),
        SizedBox(width: gap),
        column(56, const <Widget>[
          FoCard(child: _Trend()),
          FoInfoBanner(
            title: 'Import running',
            message: 'Counts will move until it finishes.',
          ),
          FoCard(child: _Stages()),
        ]),
        SizedBox(width: gap),
        column(104, const <Widget>[
          _Range(),
          FoCard(child: _Bars()),
          FoStatCard(
            label: 'Median lead time',
            value: '4.2 d',
            note: 'Target is 5 d',
          ),
          FoCard(child: _Capacity()),
          FoStatCard(
            label: 'Open returns',
            value: '38',
            chart: FoSparkline(values: <num>[9, 7, 8, 5, 6, 4, 4]),
          ),
        ]),
      ],
    );
  }
}

class _Statuses extends StatelessWidget {
  const _Statuses();

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: context.foSpacing.sm,
      runSpacing: context.foSpacing.sm,
      children: const <Widget>[
        FoStatusChip.tone(label: 'Live', tone: FoStatusTone.success),
        FoStatusChip.tone(label: 'Delayed', tone: FoStatusTone.warning),
        FoStatusChip.tone(label: 'Blocked', tone: FoStatusTone.danger),
        FoStatusChip.tone(label: 'Queued', tone: FoStatusTone.info),
      ],
    );
  }
}

class _Form extends StatelessWidget {
  const _Form();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        const FoTextField(label: 'Report name', initialValue: 'Weekly stock'),
        SizedBox(height: context.foSpacing.sm),
        FoSwitchTile(value: true, title: 'Send hourly', onChanged: (_) {}),
        SizedBox(height: context.foSpacing.sm),
        Row(
          children: <Widget>[
            FoButton(
              label: 'New report',
              icon: Icons.add,
              variant: FoButtonVariant.primary,
              onPressed: () {},
            ),
            SizedBox(width: context.foSpacing.sm),
            FoButton(
              label: 'Cancel',
              variant: FoButtonVariant.secondary,
              onPressed: () {},
            ),
          ],
        ),
      ],
    );
  }
}

class _Trend extends StatelessWidget {
  const _Trend();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 230,
      child: FoTrendChart(
        dates: <String>[
          '2026-03-02',
          '2026-03-09',
          '2026-03-16',
          '2026-03-23',
          '2026-03-30',
          '2026-04-06',
        ],
        series: <FoTrendSeries>[
          FoTrendSeries(
            label: 'Accepted',
            values: <num>[410, 520, 495, 640, 690, 780],
          ),
          FoTrendSeries(
            label: 'Rejected',
            values: <num>[80, 96, 130, 118, 124, 132],
          ),
        ],
      ),
    );
  }
}

class _Stages extends StatelessWidget {
  const _Stages();

  @override
  Widget build(BuildContext context) {
    return const FoStageFunnel(
      stages: <FoFunnelStage>[
        FoFunnelStage(label: 'Received', qty: 2400),
        FoFunnelStage(label: 'Checked', qty: 1900),
        FoFunnelStage(label: 'Packed', qty: 1350),
        FoFunnelStage(label: 'Shipped', qty: 920),
      ],
    );
  }
}

class _Range extends StatelessWidget {
  const _Range();

  @override
  Widget build(BuildContext context) {
    return FoSegmentedControl(
      segments: const <FoSegment>[
        FoSegment(label: 'All', count: 47),
        FoSegment(label: 'Mine', count: 8),
        FoSegment(label: 'Late', count: 3),
      ],
      selectedIndex: 0,
      onSelected: (_) {},
    );
  }
}

class _Bars extends StatelessWidget {
  const _Bars();

  @override
  Widget build(BuildContext context) {
    return const SizedBox(
      height: 170,
      child: FoBarChart(
        groups: <FoBarGroup>[
          FoBarGroup(label: 'Mon', values: <num>[34]),
          FoBarGroup(label: 'Tue', values: <num>[52]),
          FoBarGroup(label: 'Wed', values: <num>[46]),
          FoBarGroup(label: 'Thu', values: <num>[68]),
          FoBarGroup(label: 'Fri', values: <num>[59]),
        ],
        seriesLabels: <String>['Units'],
      ),
    );
  }
}

class _Capacity extends StatelessWidget {
  const _Capacity();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: <Widget>[
        Text('STORAGE USED', style: context.foText.caption),
        SizedBox(height: context.foSpacing.sm),
        const FoProgressBar(
          value: 68,
          max: 100,
          semanticLabel: 'Storage used',
          semanticValue: '68 of 100',
        ),
      ],
    );
  }
}
