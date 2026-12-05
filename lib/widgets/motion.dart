import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../core/config/theme/app_colors.dart';
import '../core/config/theme/app_theme.dart';

/// Fades and slides its child in the first time it scrolls into view.
class Reveal extends StatefulWidget {
  final Widget child;
  final Duration delay;
  final double dy;
  final double dx;
  const Reveal({super.key, required this.child, this.delay = Duration.zero, this.dy = 40, this.dx = 0});

  @override
  State<Reveal> createState() => _RevealState();
}

class _RevealState extends State<Reveal> {
  late final Key _key = Key('reveal-${identityHashCode(this)}');
  bool _shown = false;

  void _onVisible(VisibilityInfo info) {
    if (_shown || info.visibleFraction < 0.06) return;
    Future.delayed(widget.delay, () {
      if (mounted) setState(() => _shown = true);
    });
  }

  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _key,
      onVisibilityChanged: _onVisible,
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _shown ? 1 : 0),
        duration: const Duration(milliseconds: 850),
        curve: Curves.easeOutCubic,
        builder: (context, t, child) => Opacity(
          opacity: t,
          child: Transform.translate(offset: Offset(widget.dx * (1 - t), widget.dy * (1 - t)), child: child),
        ),
        child: widget.child,
      ),
    );
  }
}

/// Animates an integer from 0 when it becomes visible.
class CountUp extends StatefulWidget {
  final int value;
  final String suffix;
  final TextStyle style;
  const CountUp({super.key, required this.value, this.suffix = '', required this.style});

  @override
  State<CountUp> createState() => _CountUpState();
}

class _CountUpState extends State<CountUp> {
  late final Key _key = Key('count-${identityHashCode(this)}');
  bool _go = false;
  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _key,
      onVisibilityChanged: (i) {
        if (!_go && i.visibleFraction > 0.3 && mounted) setState(() => _go = true);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _go ? widget.value.toDouble() : 0),
        duration: const Duration(milliseconds: 1800),
        curve: Curves.easeOutExpo,
        builder: (_, v, __) => Text('${v.round()}${widget.suffix}', style: widget.style),
      ),
    );
  }
}

/// Cycles through words with a vertical slide.
class RotatingText extends StatefulWidget {
  final List<String> words;
  final TextStyle style;
  final Duration every;
  const RotatingText({super.key, required this.words, required this.style, this.every = const Duration(milliseconds: 2200)});

  @override
  State<RotatingText> createState() => _RotatingTextState();
}

class _RotatingTextState extends State<RotatingText> {
  int _i = 0;
  Timer? _t;
  @override
  void initState() {
    super.initState();
    _t = Timer.periodic(widget.every, (_) => setState(() => _i = (_i + 1) % widget.words.length));
  }

  @override
  void dispose() {
    _t?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ClipRect(
      child: AnimatedSwitcher(
        duration: const Duration(milliseconds: 550),
        switchInCurve: Curves.easeOutBack,
        switchOutCurve: Curves.easeIn,
        layoutBuilder: (cur, prev) => Stack(alignment: Alignment.centerLeft, children: [...prev, if (cur != null) cur]),
        transitionBuilder: (child, anim) {
          final incoming = child.key == ValueKey(_i);
          final slide = Tween<Offset>(begin: Offset(0, incoming ? 1 : -1), end: Offset.zero).animate(anim);
          return SlideTransition(position: slide, child: FadeTransition(opacity: anim, child: child));
        },
        child: Text(widget.words[_i], key: ValueKey(_i), style: widget.style),
      ),
    );
  }
}

/// Letters that fly in one by one, with blur.
class StaggerText extends StatelessWidget {
  final String text;
  final TextStyle style;
  final Duration delay;
  final int stepMs;
  const StaggerText(this.text, {super.key, required this.style, this.delay = Duration.zero, this.stepMs = 45});

  @override
  Widget build(BuildContext context) {
    // Letters animate one by one, but lines only break between words.
    final words = text.split(' ');
    var i = 0;
    final children = <Widget>[];
    for (var w = 0; w < words.length; w++) {
      final letters = <Widget>[];
      for (final ch in words[w].characters) {
        letters.add(Text(ch, style: style)
            .animate(delay: delay + Duration(milliseconds: i * stepMs))
            .fadeIn(duration: 600.ms)
            .slideY(begin: 0.55, end: 0, duration: 750.ms, curve: Curves.easeOutCubic)
            .blurXY(begin: 10, end: 0, duration: 600.ms)
            .rotate(begin: 0.02, end: 0, duration: 700.ms));
        i++;
      }
      if (w < words.length - 1) letters.add(Text(' ', style: style));
      i++;
      children.add(Row(mainAxisSize: MainAxisSize.min, children: letters));
    }
    return Wrap(children: children);
  }
}

/// Endless horizontal ticker. Pauses on hover.
class Marquee extends StatefulWidget {
  final List<Widget> children;
  final double speed; // px per second
  final double height;
  final bool reverse;
  const Marquee({super.key, required this.children, this.speed = 60, this.height = 60, this.reverse = false});

  @override
  State<Marquee> createState() => _MarqueeState();
}

class _MarqueeState extends State<Marquee> with SingleTickerProviderStateMixin {
  final _c = ScrollController(initialScrollOffset: 100000);
  late final Ticker _ticker;
  Duration _last = Duration.zero;
  bool _paused = false;

  @override
  void initState() {
    super.initState();
    _ticker = createTicker((elapsed) {
      final dt = (elapsed - _last).inMicroseconds / 1e6;
      _last = elapsed;
      if (_paused || !_c.hasClients) return;
      final v = widget.speed * (widget.reverse ? -1 : 1) * dt;
      _c.jumpTo(_c.offset + v);
    })
      ..start();
  }

  @override
  void dispose() {
    _ticker.dispose();
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => _paused = true,
      onExit: (_) => _paused = false,
      child: SizedBox(
        height: widget.height,
        child: ShaderMask(
          shaderCallback: (r) => const LinearGradient(
            colors: [Colors.transparent, Colors.black, Colors.black, Colors.transparent],
            stops: [0, 0.08, 0.92, 1],
          ).createShader(r),
          blendMode: BlendMode.dstIn,
          child: ListView.builder(
            controller: _c,
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            itemBuilder: (_, i) => Center(child: widget.children[i % widget.children.length]),
          ),
        ),
      ),
    );
  }
}

/// 3D tilt on hover with a soft glare that follows the pointer.
class TiltCard extends StatefulWidget {
  final Widget Function(BuildContext context, bool hovered) builder;
  final double maxTilt;
  final VoidCallback? onTap;
  final BorderRadius radius;
  const TiltCard({super.key, required this.builder, this.maxTilt = 0.12, this.onTap, this.radius = const BorderRadius.all(Radius.circular(28))});

  @override
  State<TiltCard> createState() => _TiltCardState();
}

class _TiltCardState extends State<TiltCard> {
  Offset _tilt = Offset.zero; // -1..1
  Offset _glare = const Offset(0.5, 0.5);
  bool _hover = false;

  void _update(Offset local, Size size) {
    final nx = (local.dx / size.width).clamp(0.0, 1.0);
    final ny = (local.dy / size.height).clamp(0.0, 1.0);
    setState(() {
      _glare = Offset(nx, ny);
      _tilt = Offset(nx * 2 - 1, ny * 2 - 1);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: widget.onTap != null ? SystemMouseCursors.click : MouseCursor.defer,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() {
        _hover = false;
        _tilt = Offset.zero;
      }),
      onHover: (e) {
        final box = context.findRenderObject() as RenderBox?;
        if (box != null) _update(e.localPosition, box.size);
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: TweenAnimationBuilder<Offset>(
          tween: Tween(end: _tilt),
          duration: const Duration(milliseconds: 260),
          curve: Curves.easeOutCubic,
          builder: (context, t, child) {
            final m = Matrix4.identity()
              ..setEntry(3, 2, 0.0011)
              ..rotateX(-t.dy * widget.maxTilt)
              ..rotateY(t.dx * widget.maxTilt);
            return Transform(alignment: Alignment.center, transform: m, child: child);
          },
          child: Stack(children: [
            widget.builder(context, _hover),
            Positioned.fill(
              child: IgnorePointer(
                child: AnimatedOpacity(
                  opacity: _hover ? 1 : 0,
                  duration: const Duration(milliseconds: 250),
                  child: ClipRRect(
                    borderRadius: widget.radius,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: Alignment(_glare.dx * 2 - 1, _glare.dy * 2 - 1),
                          radius: 0.9,
                          colors: [Colors.white.withValues(alpha: 0.28), Colors.white.withValues(alpha: 0)],
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

/// Gentle bobbing used for floating badges.
class Floating extends StatefulWidget {
  final Widget child;
  final double amplitude;
  final Duration period;
  final double phase;
  const Floating({super.key, required this.child, this.amplitude = 8, this.period = const Duration(seconds: 4), this.phase = 0});

  @override
  State<Floating> createState() => _FloatingState();
}

class _FloatingState extends State<Floating> with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(vsync: this, duration: widget.period)..repeat();
  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _c,
      builder: (_, child) => Transform.translate(
        offset: Offset(0, math.sin((_c.value + widget.phase) * 2 * math.pi) * widget.amplitude),
        child: child,
      ),
      child: widget.child,
    );
  }
}

/// A pulsing dot ("available" indicator).
class PulseDot extends StatelessWidget {
  final Color color;
  const PulseDot({super.key, this.color = const Color(0xFF2DB86B)});
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 14,
      height: 14,
      child: Stack(alignment: Alignment.center, children: [
        Container(width: 14, height: 14, decoration: BoxDecoration(shape: BoxShape.circle, color: color.withValues(alpha: 0.35)))
            .animate(onPlay: (c) => c.repeat())
            .scale(begin: const Offset(0.5, 0.5), end: const Offset(1.6, 1.6), duration: 1400.ms)
            .fadeOut(duration: 1400.ms),
        Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: color)),
      ]),
    );
  }
}

/// Section title block: eyebrow + split heading + optional intro.
class SectionTitle extends StatelessWidget {
  final String eyebrow, bold, serif;
  final String? intro;
  final bool center;
  const SectionTitle({super.key, required this.eyebrow, required this.bold, required this.serif, this.intro, this.center = false});

  @override
  Widget build(BuildContext context) {
    final w = MediaQuery.sizeOf(context).width;
    final size = w < 700 ? 34.0 : (w < 1100 ? 46.0 : 58.0);
    return Column(
      crossAxisAlignment: center ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Row(mainAxisSize: MainAxisSize.min, children: [
          Container(width: 22, height: 2, color: AppColors.primaryDeep),
          const SizedBox(width: 10),
          Text(eyebrow.toUpperCase(), style: AppText.label(color: AppColors.primaryDeep)),
        ]),
        const SizedBox(height: 18),
        Text.rich(
          TextSpan(children: [
            TextSpan(text: bold, style: AppText.display(size)),
            TextSpan(text: serif, style: AppText.serif(size * 1.08)),
          ]),
          textAlign: center ? TextAlign.center : TextAlign.start,
        ),
        if (intro != null) ...[
          const SizedBox(height: 18),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 620),
            child: Text(intro!, textAlign: center ? TextAlign.center : TextAlign.start, style: AppText.body(17)),
          ),
        ],
      ],
    );
  }
}
