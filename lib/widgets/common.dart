import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/config/theme/app_colors.dart';
import '../core/config/theme/app_theme.dart';

/// Screen-size helpers.
class Bp {
  static double w(BuildContext c) => MediaQuery.sizeOf(c).width;
  static bool mobile(BuildContext c) => w(c) < 700;
  static bool tablet(BuildContext c) => w(c) >= 700 && w(c) < 1100;
  static bool desktop(BuildContext c) => w(c) >= 1100;
  static double gutter(BuildContext c) => mobile(c) ? 20 : (tablet(c) ? 40 : 64);
}

Future<void> openUrl(String url) async {
  final uri = Uri.parse(url);
  await launchUrl(uri, mode: LaunchMode.externalApplication, webOnlyWindowName: '_blank');
}

/// Web path of the resume bundled as an asset.
const resumeUrl = 'assets/assets/resume/AbhayGaur%20cv2026.pdf';

/// Centers content with a max width and responsive side padding.
class Contained extends StatelessWidget {
  final Widget child;
  final double maxWidth;
  final EdgeInsets? padding;
  const Contained({super.key, required this.child, this.maxWidth = 1240, this.padding});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        constraints: BoxConstraints(maxWidth: maxWidth + Bp.gutter(context) * 2),
        padding: padding ?? EdgeInsets.symmetric(horizontal: Bp.gutter(context)),
        child: child,
      ),
    );
  }
}

/// Small mono label with a gold dash, used above section headings.
class Eyebrow extends StatelessWidget {
  final String text;
  final Color color;
  const Eyebrow(this.text, {super.key, this.color = AppColors.primaryDeep});

  @override
  Widget build(BuildContext context) {
    return Row(mainAxisSize: MainAxisSize.min, children: [
      Container(width: 22, height: 2, color: color),
      const SizedBox(width: 10),
      Flexible(child: Text(text.toUpperCase(), style: AppText.label(color: color))),
    ]);
  }
}

/// Heading made of a bold sans part and an italic serif part.
class SplitHeading extends StatelessWidget {
  final String bold;
  final String serif;
  final double size;
  final TextAlign align;
  final Color serifColor;
  const SplitHeading({super.key, required this.bold, required this.serif, this.size = 56, this.align = TextAlign.start, this.serifColor = AppColors.primary});

  @override
  Widget build(BuildContext context) {
    final s = Bp.mobile(context) ? size * 0.62 : (Bp.tablet(context) ? size * 0.8 : size);
    return Text.rich(
      TextSpan(children: [
        TextSpan(text: bold, style: AppText.display(s)),
        TextSpan(text: serif, style: AppText.serif(s * 1.08, color: serifColor)),
      ]),
      textAlign: align,
    );
  }
}

class Pill extends StatelessWidget {
  final String text;
  final Color? color;
  final bool filled;
  const Pill(this.text, {super.key, this.color, this.filled = false});

  @override
  Widget build(BuildContext context) {
    final c = color ?? AppColors.inkSoft;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: filled ? c.withValues(alpha: 0.12) : Colors.white.withValues(alpha: 0.6),
        borderRadius: BorderRadius.circular(100),
        border: Border.all(color: filled ? c.withValues(alpha: 0.25) : AppColors.line),
      ),
      child: Text(text, style: AppText.body(12.5, color: filled ? c : AppColors.inkSoft, weight: FontWeight.w500, height: 1.2)),
    );
  }
}

/// Button that leans toward the pointer ("magnetic") and lifts on hover.
class MagneticButton extends StatefulWidget {
  final String label;
  final VoidCallback onTap;
  final bool dark;
  final IconData? icon;
  final Color? color;
  const MagneticButton({super.key, required this.label, required this.onTap, this.dark = true, this.icon, this.color});

  @override
  State<MagneticButton> createState() => _MagneticButtonState();
}

class _MagneticButtonState extends State<MagneticButton> {
  Offset _pull = Offset.zero;
  bool _hover = false;

  @override
  Widget build(BuildContext context) {
    final bg = widget.dark ? (widget.color ?? AppColors.ink) : Colors.transparent;
    final fg = widget.dark ? Colors.white : AppColors.ink;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _hover = true),
      onExit: (_) => setState(() {
        _hover = false;
        _pull = Offset.zero;
      }),
      onHover: (e) {
        final box = context.findRenderObject() as RenderBox?;
        if (box == null) return;
        final c = box.size.center(Offset.zero);
        setState(() => _pull = (e.localPosition - c) * 0.22);
      },
      child: GestureDetector(
        onTap: widget.onTap,
        child: TweenAnimationBuilder<Offset>(
          tween: Tween(end: _pull),
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
          builder: (context, o, child) => Transform.translate(offset: o, child: child),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            decoration: BoxDecoration(
              color: _hover && !widget.dark ? AppColors.ink : bg,
              borderRadius: BorderRadius.circular(100),
              border: Border.all(color: AppColors.ink, width: 1.4),
              boxShadow: [
                if (_hover) BoxShadow(color: (widget.color ?? AppColors.primary).withValues(alpha: 0.35), blurRadius: 28, offset: const Offset(0, 10)),
              ],
            ),
            child: Row(mainAxisSize: MainAxisSize.min, children: [
              Text(widget.label,
                  style: AppText.body(15, color: _hover && !widget.dark ? Colors.white : fg, weight: FontWeight.w600, height: 1.1)),
              const SizedBox(width: 10),
              AnimatedRotation(
                turns: _hover ? 0 : -0.125,
                duration: const Duration(milliseconds: 250),
                child: Icon(widget.icon ?? Icons.arrow_forward_rounded, size: 18, color: _hover && !widget.dark ? Colors.white : fg),
              ),
            ]),
          ),
        ),
      ),
    );
  }
}

/// Text link with an animated underline.
class HoverLink extends StatefulWidget {
  final String text;
  final VoidCallback onTap;
  final TextStyle? style;
  final IconData? icon;
  final bool arrow;
  const HoverLink({super.key, required this.text, required this.onTap, this.style, this.icon, this.arrow = true});

  @override
  State<HoverLink> createState() => _HoverLinkState();
}

class _HoverLinkState extends State<HoverLink> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final style = widget.style ?? AppText.body(15, color: AppColors.ink, weight: FontWeight.w600);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: Column(mainAxisSize: MainAxisSize.min, crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(mainAxisSize: MainAxisSize.min, children: [
            if (widget.icon != null) ...[Icon(widget.icon, size: 17, color: style.color), const SizedBox(width: 8)],
            Text(widget.text, style: style),
            if (widget.arrow)
            AnimatedPadding(
              duration: const Duration(milliseconds: 200),
              padding: EdgeInsets.only(left: _h ? 8 : 4),
              child: Icon(Icons.north_east_rounded, size: 15, color: style.color),
            ),
          ]),
          const SizedBox(height: 3),
          AnimatedContainer(
            duration: const Duration(milliseconds: 280),
            curve: Curves.easeOutCubic,
            height: 1.5,
            width: _h ? 60 : 0,
            color: AppColors.primary,
          ),
        ]),
      ),
    );
  }
}

void go(String route) => Get.toNamed(route);
