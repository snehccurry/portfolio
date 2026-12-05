import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:get/get.dart';

import '../../core/config/theme/app_colors.dart';
import '../../core/config/theme/app_theme.dart';
import '../../data/models.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';
import '../../widgets/motion.dart';
import '../../widgets/site_scaffold.dart';
import '../not_found/not_found_page.dart';

class ProjectPage extends StatelessWidget {
  const ProjectPage({super.key});

  @override
  Widget build(BuildContext context) {
    final project = repo.bySlug(Get.parameters['slug']);
    if (project == null) return const NotFoundPage();
    return _ProjectView(key: ValueKey(project.slug), project: project);
  }
}

class _ProjectView extends StatelessWidget {
  final Project project;
  const _ProjectView({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final p = project;
    final mobile = Bp.mobile(context);
    final wide = Bp.desktop(context);

    return SiteScaffold(active: '/work', children: [
      Contained(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(height: mobile ? 0 : 20),
          HoverLink(text: '← All work', arrow: false, onTap: () => Get.toNamed('/work'), style: AppText.body(14, color: AppColors.inkSoft, weight: FontWeight.w600))
              .animate()
              .fadeIn(),
          const SizedBox(height: 30),
          Wrap(spacing: 10, runSpacing: 10, crossAxisAlignment: WrapCrossAlignment.center, children: [
            Pill(p.category, color: p.accent, filled: true),
            Pill(p.status),
            for (final pl in p.platforms) Pill(pl),
          ]).animate().fadeIn(duration: 500.ms).slideY(begin: 0.3),
          const SizedBox(height: 22),
          StaggerText(p.name, style: AppText.display(mobile ? 52 : 118), stepMs: 35),
          Text(p.tagline, style: AppText.serif(mobile ? 30 : 52, color: p.accent))
              .animate(delay: 400.ms)
              .fadeIn(duration: 700.ms)
              .slideX(begin: -0.05),
          const SizedBox(height: 26),
          wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Expanded(flex: 3, child: Text(p.summary, style: AppText.body(19, color: AppColors.ink))),
                  const SizedBox(width: 60),
                  Expanded(flex: 2, child: _LinkButtons(project: p)),
                ])
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(p.summary, style: AppText.body(17, color: AppColors.ink)),
                  const SizedBox(height: 24),
                  _LinkButtons(project: p),
                ]),
          const SizedBox(height: 50),
        ]).animate(delay: 100.ms).fadeIn(duration: 500.ms),
      ),
      // Hero mockup with an accent glow.
      Contained(
        maxWidth: 1400,
        child: Reveal(
          dy: 80,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(mobile ? 20 : 36),
              boxShadow: [BoxShadow(color: p.accent.withValues(alpha: 0.35), blurRadius: 120, offset: const Offset(0, 40))],
            ),
            child: TiltCard(
              maxTilt: 0.03,
              radius: BorderRadius.circular(mobile ? 20 : 36),
              onTap: () => openLightbox(context, p, 0),
              builder: (_, hover) => ClipRRect(
                borderRadius: BorderRadius.circular(mobile ? 20 : 36),
                child: AnimatedScale(
                  scale: hover ? 1.03 : 1,
                  duration: const Duration(milliseconds: 700),
                  curve: Curves.easeOutCubic,
                  child: _ProjectImage(project: p, image: p.images.first, fit: BoxFit.cover, heroHeight: mobile ? 260 : null),
                ),
              ),
            ),
          ),
        ),
      ),
      const SizedBox(height: 110),
      Contained(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Reveal(child: Text(p.description, style: AppText.display(mobile ? 24 : 36, weight: FontWeight.w600))),
          const SizedBox(height: 70),
          _ProblemApproach(project: p),
          const SizedBox(height: 100),
          Reveal(child: SectionTitle(eyebrow: 'What it does', bold: 'Features ', serif: 'worth a look.')),
          const SizedBox(height: 40),
          _Features(project: p),
          const SizedBox(height: 100),
          Reveal(child: SectionTitle(eyebrow: 'Built with', bold: 'The ', serif: 'stack.')),
          const SizedBox(height: 30),
          Reveal(
            child: Wrap(spacing: 12, runSpacing: 12, children: [
              for (var i = 0; i < p.stack.length; i++)
                _StackChip(label: p.stack[i], accent: p.accent)
                    .animate(delay: (60 * i).ms)
                    .fadeIn()
                    .scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack),
            ]),
          ),
          if (p.images.length > 1) ...[
            const SizedBox(height: 110),
            Reveal(
              child: SectionTitle(
                eyebrow: 'Gallery · ${p.images.length} shots',
                bold: 'See it ',
                serif: 'up close.',
                intro: 'Swipe, use the arrows or click a shot to open it full screen and zoom.',
              ),
            ),
            const SizedBox(height: 40),
            Reveal(child: _Gallery(project: p)),
          ],
          const SizedBox(height: 120),
          _NextPrev(project: p),
        ]),
      ),
    ]);
  }
}

class _ProjectImage extends StatelessWidget {
  final Project project;
  final ProjectImage image;
  final BoxFit fit;
  final double? heroHeight;
  const _ProjectImage({required this.project, required this.image, this.fit = BoxFit.contain, this.heroHeight});

  @override
  Widget build(BuildContext context) {
    final img = Image.asset(project.imagePath(image), fit: fit, filterQuality: FilterQuality.medium);
    if (image.phone) {
      return Container(
        color: project.accent.withValues(alpha: 0.12),
        height: heroHeight ?? 560,
        alignment: Alignment.center,
        padding: const EdgeInsets.symmetric(vertical: 20),
        child: Image.asset(project.imagePath(image), fit: BoxFit.contain),
      );
    }
    if (heroHeight != null) return SizedBox(height: heroHeight, width: double.infinity, child: img);
    return img;
  }
}

class _LinkButtons extends StatelessWidget {
  final Project project;
  const _LinkButtons({required this.project});
  @override
  Widget build(BuildContext context) {
    if (project.links.isEmpty) return const SizedBox.shrink();
    return Wrap(spacing: 12, runSpacing: 12, children: [
      for (var i = 0; i < project.links.length; i++)
        MagneticButton(
          label: project.links[i].label,
          dark: i == 0,
          color: i == 0 ? AppColors.ink : null,
          icon: Icons.arrow_outward_rounded,
          onTap: () => openUrl(project.links[i].url),
        ),
    ]);
  }
}

class _ProblemApproach extends StatelessWidget {
  final Project project;
  const _ProblemApproach({required this.project});

  @override
  Widget build(BuildContext context) {
    Widget card(String label, String body, IconData icon, bool dark, int i) => Reveal(
          delay: (i * 120).ms,
          child: Container(
            padding: const EdgeInsets.all(34),
            decoration: BoxDecoration(
              color: dark ? AppColors.ink : Colors.white,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(color: dark ? AppColors.ink : AppColors.line),
            ),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: project.accent.withValues(alpha: dark ? 0.25 : 0.14), shape: BoxShape.circle),
                child: Icon(icon, color: dark ? Colors.white : project.accent),
              ),
              const SizedBox(height: 24),
              Text(label.toUpperCase(), style: AppText.label(color: dark ? AppColors.primary : AppColors.primaryDeep)),
              const SizedBox(height: 12),
              Text(body, style: AppText.body(18, color: dark ? Colors.white : AppColors.ink, height: 1.55)),
            ]),
          ),
        );
    final a = card('The problem', project.problem, Icons.help_outline_rounded, false, 0);
    final b = card('The approach', project.approach, Icons.lightbulb_outline_rounded, true, 1);
    return Bp.mobile(context)
        ? Column(children: [a, const SizedBox(height: 16), b])
        : IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.stretch, children: [Expanded(child: a), const SizedBox(width: 20), Expanded(child: b)]));
  }
}

class _Features extends StatelessWidget {
  final Project project;
  const _Features({required this.project});
  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, c) {
      final cols = c.maxWidth < 700 ? 1 : (c.maxWidth < 1100 ? 2 : 3);
      final w = math.max(0.0, (c.maxWidth - 18 * (cols - 1)) / cols);
      return Wrap(spacing: 18, runSpacing: 18, children: [
        for (var i = 0; i < project.features.length; i++)
          SizedBox(width: w, child: Reveal(delay: (i * 80).ms, child: _FeatureTile(index: i, text: project.features[i], accent: project.accent))),
      ]);
    });
  }
}

class _FeatureTile extends StatefulWidget {
  final int index;
  final String text;
  final Color accent;
  const _FeatureTile({required this.index, required this.text, required this.accent});
  @override
  State<_FeatureTile> createState() => _FeatureTileState();
}

class _FeatureTileState extends State<_FeatureTile> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 280),
        height: 190,
        padding: const EdgeInsets.all(26),
        transform: Matrix4.translationValues(0, _h ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: _h ? widget.accent.withValues(alpha: 0.1) : Colors.white,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: _h ? widget.accent.withValues(alpha: 0.5) : AppColors.line),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text((widget.index + 1).toString().padLeft(2, '0'), style: AppText.serif(34, color: widget.accent)),
          const Spacer(),
          Text(widget.text, style: AppText.body(16, color: AppColors.ink, weight: FontWeight.w500, height: 1.45)),
        ]),
      ),
    );
  }
}

class _StackChip extends StatefulWidget {
  final String label;
  final Color accent;
  const _StackChip({required this.label, required this.accent});
  @override
  State<_StackChip> createState() => _StackChipState();
}

class _StackChipState extends State<_StackChip> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 220),
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
        decoration: BoxDecoration(
          color: _h ? widget.accent : Colors.white,
          borderRadius: BorderRadius.circular(100),
          border: Border.all(color: _h ? widget.accent : AppColors.line),
        ),
        child: Text(widget.label, style: AppText.body(16, color: _h ? Colors.white : AppColors.ink, weight: FontWeight.w600, height: 1.1)),
      ),
    );
  }
}

// ──────────────────────────────── Gallery ───────────────────────────────

class _Gallery extends StatefulWidget {
  final Project project;
  const _Gallery({required this.project});
  @override
  State<_Gallery> createState() => _GalleryState();
}

class _GalleryState extends State<_Gallery> {
  late final PageController _pc = PageController(viewportFraction: 1);
  int _i = 0;

  void _goTo(int i) {
    final n = widget.project.images.length;
    _pc.animateToPage((i + n) % n, duration: const Duration(milliseconds: 600), curve: Curves.easeInOutCubic);
  }

  @override
  void dispose() {
    _pc.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    final mobile = Bp.mobile(context);
    final h = mobile ? 260.0 : 640.0;
    return Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      ClipRRect(
        borderRadius: BorderRadius.circular(mobile ? 20 : 32),
        child: Container(
          height: h,
          color: p.accent.withValues(alpha: 0.1),
          child: Stack(children: [
            PageView.builder(
              controller: _pc,
              itemCount: p.images.length,
              onPageChanged: (i) => setState(() => _i = i),
              itemBuilder: (_, i) => AnimatedBuilder(
                animation: _pc,
                builder: (_, child) {
                  double d = 0;
                  if (_pc.position.haveDimensions) d = (_pc.page! - i).clamp(-1, 1);
                  return Transform.scale(scale: 1 - d.abs() * 0.12, child: Opacity(opacity: 1 - d.abs() * 0.5, child: child));
                },
                child: GestureDetector(
                  onTap: () => openLightbox(context, p, i),
                  child: MouseRegion(
                    cursor: SystemMouseCursors.zoomIn,
                    child: Padding(
                      padding: EdgeInsets.all(p.images[i].phone ? 24 : 0),
                      child: Image.asset(
                        p.imagePath(p.images[i]),
                        fit: p.images[i].phone ? BoxFit.contain : BoxFit.cover,
                        width: double.infinity,
                        height: double.infinity,
                        filterQuality: FilterQuality.medium,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            Positioned(left: 16, top: 0, bottom: 0, child: Center(child: _ArrowButton(icon: Icons.chevron_left_rounded, onTap: () => _goTo(_i - 1)))),
            Positioned(right: 16, top: 0, bottom: 0, child: Center(child: _ArrowButton(icon: Icons.chevron_right_rounded, onTap: () => _goTo(_i + 1)))),
            Positioned(
              right: 20,
              bottom: 20,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                decoration: BoxDecoration(color: Colors.black.withValues(alpha: 0.55), borderRadius: BorderRadius.circular(100)),
                child: Row(children: [
                  const Icon(Icons.zoom_out_map_rounded, size: 14, color: Colors.white),
                  const SizedBox(width: 6),
                  Text('${_i + 1} / ${p.images.length}', style: AppText.body(12.5, color: Colors.white, weight: FontWeight.w600, height: 1.1)),
                ]),
              ),
            ),
          ]),
        ),
      ),
      const SizedBox(height: 18),
      AnimatedSwitcher(
        duration: const Duration(milliseconds: 300),
        child: Text(p.images[_i].caption, key: ValueKey(_i), style: AppText.serif(26, color: AppColors.ink)),
      ),
      const SizedBox(height: 18),
      SizedBox(
        height: 74,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          itemCount: p.images.length,
          separatorBuilder: (_, __) => const SizedBox(width: 10),
          itemBuilder: (_, i) => GestureDetector(
            onTap: () => _goTo(i),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: p.images[i].phone ? 50 : 112,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: i == _i ? p.accent : Colors.transparent, width: 2),
                ),
                child: AnimatedOpacity(
                  duration: const Duration(milliseconds: 250),
                  opacity: i == _i ? 1 : 0.5,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.asset(p.imagePath(p.images[i]), fit: BoxFit.cover, cacheWidth: 240),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    ]);
  }
}

class _ArrowButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  final bool light;
  const _ArrowButton({required this.icon, required this.onTap, this.light = true});
  @override
  State<_ArrowButton> createState() => _ArrowButtonState();
}

class _ArrowButtonState extends State<_ArrowButton> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedScale(
          scale: _h ? 1.12 : 1,
          duration: const Duration(milliseconds: 200),
          child: Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: widget.light ? Colors.white.withValues(alpha: 0.92) : Colors.white12,
              shape: BoxShape.circle,
              boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.15), blurRadius: 16)],
            ),
            child: Icon(widget.icon, color: widget.light ? AppColors.ink : Colors.white, size: 28),
          ),
        ),
      ),
    );
  }
}

/// Fullscreen viewer with zoom, arrows and keyboard support.
void openLightbox(BuildContext context, Project p, int start) {
  showGeneralDialog(
    context: context,
    barrierDismissible: true,
    barrierLabel: 'lightbox',
    barrierColor: Colors.black.withValues(alpha: 0.92),
    transitionDuration: const Duration(milliseconds: 300),
    pageBuilder: (ctx, _, __) => _Lightbox(project: p, start: start),
    transitionBuilder: (ctx, a, _, child) => FadeTransition(
      opacity: a,
      child: ScaleTransition(scale: Tween(begin: 0.95, end: 1.0).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)), child: child),
    ),
  );
}

class _Lightbox extends StatefulWidget {
  final Project project;
  final int start;
  const _Lightbox({required this.project, required this.start});
  @override
  State<_Lightbox> createState() => _LightboxState();
}

class _LightboxState extends State<_Lightbox> {
  late final PageController _pc = PageController(initialPage: widget.start);
  late int _i = widget.start;
  final _focus = FocusNode();

  void _step(int d) {
    final n = widget.project.images.length;
    _pc.animateToPage((_i + d + n) % n, duration: const Duration(milliseconds: 400), curve: Curves.easeOutCubic);
  }

  @override
  void dispose() {
    _pc.dispose();
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = widget.project;
    return KeyboardListener(
      focusNode: _focus,
      autofocus: true,
      onKeyEvent: (e) {
        if (e is! KeyDownEvent) return;
        if (e.logicalKey == LogicalKeyboardKey.arrowRight) _step(1);
        if (e.logicalKey == LogicalKeyboardKey.arrowLeft) _step(-1);
        if (e.logicalKey == LogicalKeyboardKey.escape) Navigator.pop(context);
      },
      child: Material(
        color: Colors.transparent,
        child: SafeArea(
          child: Stack(children: [
            PageView.builder(
              controller: _pc,
              itemCount: p.images.length,
              onPageChanged: (i) => setState(() => _i = i),
              itemBuilder: (_, i) => Padding(
                padding: const EdgeInsets.fromLTRB(20, 70, 20, 80),
                child: InteractiveViewer(
                  minScale: 1,
                  maxScale: 5,
                  child: Center(child: Image.asset(p.imagePath(p.images[i]), fit: BoxFit.contain)),
                ),
              ),
            ),
            Positioned(
              top: 16,
              left: 24,
              right: 16,
              child: Row(children: [
                Text('${p.name}  ·  ${_i + 1}/${p.images.length}', style: AppText.label(color: Colors.white70, size: 13)),
                const Spacer(),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close_rounded, color: Colors.white, size: 30)),
              ]),
            ),
            Positioned(left: 16, top: 0, bottom: 0, child: Center(child: _ArrowButton(icon: Icons.chevron_left_rounded, light: false, onTap: () => _step(-1)))),
            Positioned(right: 16, top: 0, bottom: 0, child: Center(child: _ArrowButton(icon: Icons.chevron_right_rounded, light: false, onTap: () => _step(1)))),
            Positioned(
              bottom: 24,
              left: 0,
              right: 0,
              child: Center(
                child: AnimatedSwitcher(
                  duration: const Duration(milliseconds: 250),
                  child: Text(p.images[_i].caption, key: ValueKey(_i), style: AppText.serif(24, color: Colors.white)),
                ),
              ),
            ),
          ]),
        ),
      ),
    );
  }
}

// ─────────────────────────────── Next / prev ─────────────────────────────

class _NextPrev extends StatelessWidget {
  final Project project;
  const _NextPrev({required this.project});
  @override
  Widget build(BuildContext context) {
    final prev = repo.neighbour(project, -1);
    final next = repo.neighbour(project, 1);
    final a = _NeighbourCard(project: prev, label: '← Previous');
    final b = _NeighbourCard(project: next, label: 'Next project →', alignEnd: true);
    return Bp.mobile(context)
        ? Column(children: [b, const SizedBox(height: 16), a])
        : Row(children: [Expanded(child: a), const SizedBox(width: 20), Expanded(child: b)]);
  }
}

class _NeighbourCard extends StatelessWidget {
  final Project project;
  final String label;
  final bool alignEnd;
  const _NeighbourCard({required this.project, required this.label, this.alignEnd = false});

  @override
  Widget build(BuildContext context) {
    return TiltCard(
      maxTilt: 0.06,
      onTap: () => Get.toNamed('/work/${project.slug}'),
      builder: (_, hover) => ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: SizedBox(
          height: 240,
          child: Stack(fit: StackFit.expand, children: [
            AnimatedScale(
              scale: hover ? 1.08 : 1,
              duration: const Duration(milliseconds: 600),
              child: Image.asset(project.cover, fit: BoxFit.cover),
            ),
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.bottomCenter,
                  end: Alignment.topCenter,
                  colors: [Colors.black.withValues(alpha: hover ? 0.85 : 0.75), Colors.black.withValues(alpha: 0.1)],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                crossAxisAlignment: alignEnd ? CrossAxisAlignment.end : CrossAxisAlignment.start,
                children: [
                  Text(label.toUpperCase(), style: AppText.label(color: project.accent)),
                  const SizedBox(height: 8),
                  Text(project.name, style: AppText.display(36, color: Colors.white)),
                  Text(project.tagline, style: AppText.serif(20, color: Colors.white70)),
                ],
              ),
            ),
          ]),
        ),
      ),
    );
  }
}
