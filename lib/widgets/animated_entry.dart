import 'package:material_ui/material_ui.dart';

/// A widget that animates its child with a fade + upward slide on entry.
/// Use [delay] to stagger multiple widgets.
class FadeSlideEntry extends StatefulWidget {
  const FadeSlideEntry({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 450),
    this.slideOffset = 32.0,
    this.curve = Curves.easeOut,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double slideOffset; // pixels to slide up from
  final Curve curve;

  @override
  State<FadeSlideEntry> createState() => _FadeSlideEntryState();
}

class _FadeSlideEntryState extends State<FadeSlideEntry>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _fade;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);

    _fade = Tween<double>(begin: 0, end: 1)
        .chain(CurveTween(curve: widget.curve))
        .animate(_ctrl);

    _slide = Tween<Offset>(
      begin: Offset(0, widget.slideOffset / 812.0),
      end: Offset.zero,
    ).chain(CurveTween(curve: widget.curve)).animate(_ctrl);

    Future.delayed(widget.delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}

/// A widget that animates its child with a spring-pop scale + fade on entry.
/// Ideal for buttons / CTAs.
class SpringPopEntry extends StatefulWidget {
  const SpringPopEntry({
    super.key,
    required this.child,
    this.delay = Duration.zero,
    this.duration = const Duration(milliseconds: 550),
    this.initialScale = 0.70,
  });

  final Widget child;
  final Duration delay;
  final Duration duration;
  final double initialScale;

  @override
  State<SpringPopEntry> createState() => _SpringPopEntryState();
}

class _SpringPopEntryState extends State<SpringPopEntry>
    with SingleTickerProviderStateMixin {
  late AnimationController _ctrl;
  late Animation<double> _scale;
  late Animation<double> _fade;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(vsync: this, duration: widget.duration);

    _scale = Tween<double>(begin: widget.initialScale, end: 1.0)
        .chain(CurveTween(curve: Curves.elasticOut))
        .animate(_ctrl);

    _fade = Tween<double>(begin: 0, end: 1)
        .chain(CurveTween(curve: const Interval(0, 0.4, curve: Curves.easeOut)))
        .animate(_ctrl);

    Future.delayed(widget.delay, () {
      if (mounted) _ctrl.forward();
    });
  }

  @override
  void dispose() {
    _ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: ScaleTransition(scale: _scale, child: widget.child),
    );
  }
}
