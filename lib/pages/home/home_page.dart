import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/config/theme/app_colors.dart';
import '../../core/config/theme/app_theme.dart';
import '../../data/models.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';
import '../../widgets/motion.dart';
import '../../widgets/site_scaffold.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SiteScaffold(active: '/', children: [
      _Hero(),
      SizedBox(height: 90),
      _TechMarquee(),
      SizedBox(height: 110),
      _Stats(),
      SizedBox(height: 140),
      _FeaturedWork(),
      SizedBox(height: 140),
      _Collage(),
      SizedBox(height: 140),
      _Mission(),
    ]);
  }
}

// ───────────────────────────────── Hero ─────────────────────────────────

class _Hero extends StatefulWidget {
  const _Hero();
  @override
  State<_Hero> createState() => _HeroState();
}

class _HeroState extends State<_Hero> {
  Offset _m = Offset.zero; // -1..1 pointer position inside the hero

  @override
  Widget build(BuildContext context) {
    final p = repo.profile;
    final mobile = Bp.mobile(context);
    final desktop = Bp.desktop(context);
    final nameSize = mobile ? 58.0 : (desktop ? 124.0 : 92.0);

    final text = Column(
      crossAxisAlignment: mobile ? CrossAxisAlignment.center : CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.fromLTRB(10, 8, 16, 8),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.7),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: AppColors.line),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            const PulseDot(),
            const SizedBox(width: 10),
            Flexible(child: Text('Founder, ${p.studio} · open to collaborations', style: AppText.body(13, color: AppColors.inkSoft, weight: FontWeight.w500, height: 1.2))),
          ]),
        ).animate().fadeIn(duration: 600.ms).slideY(begin: -0.4),
        const SizedBox(height: 26),
        StaggerText('Abhay', style: AppText.display(nameSize)),
        StaggerText('Gaur.', style: AppText.display(nameSize, color: AppColors.primary), delay: 260.ms),
        const SizedBox(height: 22),
        Wrap(
          crossAxisAlignment: WrapCrossAlignment.center,
          alignment: mobile ? WrapAlignment.center : WrapAlignment.start,
          children: [
            Text('I’m ', style: AppText.serif(mobile ? 28 : 38, color: AppColors.inkSoft)),
            RotatingText(words: [for (final r in p.roles) '${'aeiou'.contains(r[0].toLowerCase()) ? 'an' : 'a'} $r'], style: AppText.serif(mobile ? 28 : 38)),
          ],
        ).animate(delay: 700.ms).fadeIn(duration: 700.ms),
        const SizedBox(height: 22),
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 520),
          child: Text(p.tagline, textAlign: mobile ? TextAlign.center : TextAlign.start, style: AppText.body(mobile ? 16 : 18)),
        ).animate(delay: 850.ms).fadeIn(duration: 700.ms).slideY(begin: 0.3),
        const SizedBox(height: 34),
        Wrap(spacing: 14, runSpacing: 14, alignment: WrapAlignment.center, children: [
          MagneticButton(label: 'See my work', onTap: () => go('/work')),
          MagneticButton(label: 'About me', dark: false, onTap: () => go('/about')),
        ]).animate(delay: 1000.ms).fadeIn(duration: 700.ms).slideY(begin: 0.3),
      ],
    );

    final photo = TweenAnimationBuilder<Offset>(
      tween: Tween(end: _m),
      duration: const Duration(milliseconds: 500),
      curve: Curves.easeOutCubic,
      builder: (context, m, _) => SizedBox(
        height: mobile ? 320 : 520,
        child: Stack(clipBehavior: Clip.none, alignment: Alignment.center, children: [
          // Gold blob moves opposite the pointer.
          Transform.translate(
            offset: Offset(-m.dx * 30, -m.dy * 30),
            child: Container(
              width: mobile ? 280 : 440,
              height: mobile ? 280 : 440,
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: RadialGradient(colors: [Color(0x66D0A05F), Color(0x00D0A05F)]),
              ),
            ),
          ),
          // Ghost card behind.
          Transform.translate(
            offset: Offset(m.dx * 10 + 26, m.dy * 10 + 26),
            child: Transform.rotate(
              angle: 0.06,
              child: Container(
                width: mobile ? 290 : 470,
                height: mobile ? 194 : 314,
                decoration: BoxDecoration(color: AppColors.primarySoft, borderRadius: BorderRadius.circular(30)),
              ),
            ),
          ),
          // Photo follows the pointer and straightens on hover.
          Transform(
            alignment: Alignment.center,
            transform: Matrix4.translationValues(m.dx * 22, m.dy * 22, 0)
              ..setEntry(3, 2, 0.0012)
              ..rotateY(m.dx * 0.18)
              ..rotateX(-m.dy * 0.18)
              ..rotateZ(-0.035 * (1 - m.distance.clamp(0, 1))),
            child: Container(
              width: mobile ? 290 : 470,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(30),
                boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 50, offset: const Offset(0, 24))],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: Image.asset('assets/images/abhay.png', fit: BoxFit.cover),
              ),
            ),
          ),
          // Floating badges.
          Positioned(
            top: mobile ? 0 : 30,
            left: mobile ? 0 : -10,
            child: Transform.translate(
              offset: Offset(m.dx * 40, m.dy * 40),
              child: Floating(child: _Badge(icon: 'assets/icons/coder.png', text: '20+ apps shipped')),
            ),
          ),
          Positioned(
            bottom: mobile ? 0 : 40,
            right: mobile ? 0 : -10,
            child: Transform.translate(
              offset: Offset(m.dx * 50, m.dy * 50),
              child: Floating(phase: 0.4, child: _Badge(icon: 'assets/icons/coffee.png', text: 'Cafe-hopper, always')),
            ),
          ),
          Positioned(
            bottom: mobile ? 40 : 110,
            left: mobile ? -6 : -40,
            child: Transform.translate(
              offset: Offset(m.dx * 32, m.dy * 32),
              child: Floating(phase: 0.7, child: _Badge(icon: 'assets/icons/basketball_player.png', text: 'Hooper on weekends')),
            ),
          ),
        ]),
      ),
    ).animate(delay: 400.ms).fadeIn(duration: 900.ms).scale(begin: const Offset(0.92, 0.92), curve: Curves.easeOutCubic);

    return MouseRegion(
      onHover: (e) {
        final box = context.findRenderObject() as RenderBox?;
        if (box == null) return;
        final s = box.size;
        setState(() => _m = Offset((e.localPosition.dx / s.width) * 2 - 1, (e.localPosition.dy / s.height) * 2 - 1));
      },
      onExit: (_) => setState(() => _m = Offset.zero),
      child: Contained(
        child: Padding(
          padding: EdgeInsets.only(top: mobile ? 20 : 60),
          child: mobile || Bp.tablet(context)
              ? Column(children: [text, const SizedBox(height: 60), photo])
              : Row(children: [Expanded(flex: 6, child: text), Expanded(flex: 5, child: photo)]),
        ),
      ),
    );
  }
}

class _Badge extends StatelessWidget {
  final String icon, text;
  const _Badge({required this.icon, required this.text});
  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(100),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.1), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Container(
          padding: const EdgeInsets.all(6),
          decoration: const BoxDecoration(color: AppColors.primarySoft, shape: BoxShape.circle),
          child: Image.asset(icon, width: 20, height: 20),
        ),
        const SizedBox(width: 10),
        Text(text, style: AppText.body(13.5, color: AppColors.ink, weight: FontWeight.w600, height: 1.1)),
      ]),
    );
  }
}

// ──────────────────────────────── Marquee ───────────────────────────────

class _TechMarquee extends StatelessWidget {
  const _TechMarquee();
  @override
  Widget build(BuildContext context) {
    final items = repo.profile.skills.expand((g) => g.items).toList();
    Widget word(String w, bool serif) => Padding(
          padding: const EdgeInsets.symmetric(horizontal: 22),
          child: Row(children: [
            Text(w, style: serif ? AppText.serif(34, color: Colors.white) : AppText.display(30, color: Colors.white, weight: FontWeight.w700)),
            const SizedBox(width: 44),
            const Icon(Icons.auto_awesome, color: AppColors.primary, size: 20),
          ]),
        );
    return Transform.rotate(
      angle: -0.018,
      child: Container(
        color: AppColors.ink,
        padding: const EdgeInsets.symmetric(vertical: 18),
        child: Column(children: [
          Marquee(height: 52, speed: 70, children: [for (var i = 0; i < items.length; i++) word(items[i], i.isOdd)]),
          Marquee(
            height: 52,
            speed: 50,
            reverse: true,
            children: [
              for (final p in repo.projects)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 26),
                  child: Row(children: [
                    Container(width: 10, height: 10, decoration: BoxDecoration(color: p.accent, shape: BoxShape.circle)),
                    const SizedBox(width: 12),
                    Text(p.name, style: AppText.body(20, color: Colors.white70, weight: FontWeight.w500)),
                  ]),
                ),
            ],
          ),
        ]),
      ),
    );
  }
}

// ───────────────────────────────── Stats ────────────────────────────────

class _Stats extends StatelessWidget {
  const _Stats();
  @override
  Widget build(BuildContext context) {
    final stats = repo.profile.stats;
    final mobile = Bp.mobile(context);
    return Contained(
      child: LayoutBuilder(builder: (context, c) {
        final cols = mobile ? 2 : 4;
        final w = math.max(0.0, (c.maxWidth - (cols - 1) * 16) / cols);
        return Wrap(spacing: 16, runSpacing: 16, children: [
          for (var i = 0; i < stats.length; i++)
            SizedBox(
              width: w,
              child: Reveal(
                delay: (i * 110).ms,
                child: _StatCard(stat: stats[i]),
              ),
            ),
        ]);
      }),
    );
  }
}

class _StatCard extends StatefulWidget {
  final Stat stat;
  const _StatCard({required this.stat});
  @override
  State<_StatCard> createState() => _StatCardState();
}

class _StatCardState extends State<_StatCard> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final mobile = Bp.mobile(context);
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: EdgeInsets.all(mobile ? 20 : 30),
        transform: Matrix4.translationValues(0, _h ? -6 : 0, 0),
        decoration: BoxDecoration(
          color: _h ? AppColors.ink : Colors.white,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          CountUp(
            value: widget.stat.value,
            suffix: widget.stat.suffix,
            style: AppText.display(mobile ? 46 : 72, color: _h ? AppColors.primary : AppColors.ink),
          ),
          const SizedBox(height: 8),
          Text(widget.stat.label, style: AppText.body(14.5, color: _h ? Colors.white70 : AppColors.inkSoft, weight: FontWeight.w500)),
        ]),
      ),
    );
  }
}

// ──────────────────────────────── Featured ──────────────────────────────

class _FeaturedWork extends StatelessWidget {
  const _FeaturedWork();
  @override
  Widget build(BuildContext context) {
    final list = repo.featured;
    return Contained(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Reveal(
          child: Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.end,
            spacing: 30,
            runSpacing: 20,
            children: [
              const SectionTitle(
                eyebrow: 'Selected work',
                bold: 'Things I’ve ',
                serif: 'built & shipped.',
                intro: 'Desktop apps people run every day, a student app in progress and websites built for friends.',
              ),
              HoverLink(text: 'All ${repo.projects.length} projects', onTap: () => go('/work')),
            ],
          ),
        ),
        const SizedBox(height: 70),
        for (var i = 0; i < list.length; i++) ...[
          Reveal(child: _FeatureCard(project: list[i], index: i)),
          const SizedBox(height: 40),
        ],
      ]),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final Project project;
  final int index;
  const _FeatureCard({required this.project, required this.index});

  @override
  Widget build(BuildContext context) {
    final p = project;
    final wide = Bp.desktop(context);
    final mobile = Bp.mobile(context);
    final flip = index.isOdd;

    return TiltCard(
      maxTilt: 0.05,
      radius: BorderRadius.circular(36),
      onTap: () => go('/work/${p.slug}'),
      builder: (context, hover) {
        final mockup = ClipRRect(
          borderRadius: BorderRadius.circular(22),
          child: AspectRatio(
            aspectRatio: 16 / 10,
            child: AnimatedScale(
              scale: hover ? 1.06 : 1.0,
              duration: const Duration(milliseconds: 700),
              curve: Curves.easeOutCubic,
              child: Image.asset(p.cover, fit: BoxFit.cover, filterQuality: FilterQuality.medium),
            ),
          ),
        );
        final info = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('0${index + 1}', style: AppText.serif(mobile ? 40 : 64, color: p.accent)),
          const SizedBox(height: 10),
          Text('${p.category} · ${p.platforms.join(' / ')}'.toUpperCase(), style: AppText.label(size: 11)),
          const SizedBox(height: 14),
          Text(p.name, style: AppText.display(mobile ? 36 : 54)),
          const SizedBox(height: 6),
          Text(p.tagline, style: AppText.serif(mobile ? 24 : 30, color: AppColors.inkSoft)),
          const SizedBox(height: 18),
          Text(p.summary, style: AppText.body(16)),
          const SizedBox(height: 22),
          Wrap(spacing: 8, runSpacing: 8, children: [for (final s in p.stack.take(5)) Pill(s, color: p.accent, filled: true)]),
          const SizedBox(height: 28),
          Row(children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
              decoration: BoxDecoration(color: hover ? p.accent : AppColors.ink, borderRadius: BorderRadius.circular(100)),
              child: Row(mainAxisSize: MainAxisSize.min, children: [
                Text('View case study', style: AppText.body(14.5, color: Colors.white, weight: FontWeight.w600, height: 1.1)),
                AnimatedPadding(
                  duration: const Duration(milliseconds: 300),
                  padding: EdgeInsets.only(left: hover ? 14 : 8),
                  child: const Icon(Icons.arrow_forward_rounded, color: Colors.white, size: 18),
                ),
              ]),
            ),
          ]),
        ]);

        return AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          padding: EdgeInsets.all(mobile ? 14 : 22),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(36),
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [p.accent.withValues(alpha: hover ? 0.2 : 0.12), Colors.white],
            ),
            border: Border.all(color: p.accent.withValues(alpha: hover ? 0.45 : 0.18)),
            boxShadow: [BoxShadow(color: p.accent.withValues(alpha: hover ? 0.25 : 0.0), blurRadius: 60, offset: const Offset(0, 30))],
          ),
          child: wide
              ? Row(children: [
                  if (!flip) Expanded(flex: 7, child: mockup),
                  Expanded(
                    flex: 5,
                    child: Padding(padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 20), child: info),
                  ),
                  if (flip) Expanded(flex: 7, child: mockup),
                ])
              : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  mockup,
                  Padding(padding: EdgeInsets.all(mobile ? 10 : 24), child: info),
                ]),
        );
      },
    );
  }
}

// ──────────────────────────────── Collage ───────────────────────────────

class _Collage extends StatefulWidget {
  const _Collage();
  @override
  State<_Collage> createState() => _CollageState();
}

class _CollageState extends State<_Collage> {
  int? _hovered;

  // Relative positions (x, y as fractions) and rotation for each card.
  static const _slots = [
    (0.00, 0.06, -0.10),
    (0.20, 0.00, 0.06),
    (0.42, 0.10, -0.04),
    (0.63, 0.02, 0.08),
    (0.80, 0.14, -0.07),
    (0.06, 0.46, 0.05),
    (0.27, 0.40, -0.08),
    (0.50, 0.50, 0.05),
    (0.70, 0.44, -0.05),
    (0.12, 0.72, -0.03),
    (0.36, 0.70, 0.07),
    (0.58, 0.76, -0.06),
    (0.80, 0.68, 0.04),
  ];

  @override
  Widget build(BuildContext context) {
    final projects = repo.projects;
    final mobile = Bp.mobile(context);
    return Contained(
      child: Column(children: [
        const Reveal(
          child: SectionTitle(
            eyebrow: 'The whole shelf',
            bold: 'Everything, ',
            serif: 'all at once.',
            intro: 'Hover to pull one out of the pile. Click to open it.',
            center: true,
          ),
        ),
        const SizedBox(height: 50),
        if (mobile)
          SizedBox(
            height: 260,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: projects.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, i) => SizedBox(width: 300, child: _CollageCard(project: projects[i], hovered: false, onHover: (_) {})),
            ),
          )
        else
          LayoutBuilder(builder: (context, c) {
            final w = c.maxWidth;
            final cardW = w * 0.26;
            final h = w * 0.68;
            final order = List.generate(projects.length, (i) => i);
            if (_hovered != null) {
              order
                ..remove(_hovered)
                ..add(_hovered!);
            }
            return SizedBox(
              height: h,
              child: Stack(clipBehavior: Clip.none, children: [
                for (final i in order)
                  AnimatedPositioned(
                    key: ValueKey(i),
                    duration: const Duration(milliseconds: 450),
                    curve: Curves.easeOutBack,
                    left: _slots[i % _slots.length].$1 * (w - cardW) / 0.8,
                    top: _slots[i % _slots.length].$2 * h - (_hovered == i ? 20 : 0),
                    width: cardW,
                    child: Reveal(
                      delay: (i * 60).ms,
                      dy: 80,
                      child: AnimatedRotation(
                        turns: _hovered == i ? 0 : _slots[i % _slots.length].$3 / (2 * math.pi),
                        duration: const Duration(milliseconds: 450),
                        curve: Curves.easeOutBack,
                        child: AnimatedScale(
                          scale: _hovered == i ? 1.18 : (_hovered == null ? 1 : 0.96),
                          duration: const Duration(milliseconds: 450),
                          curve: Curves.easeOutBack,
                          child: _CollageCard(
                            project: projects[i],
                            hovered: _hovered == i,
                            onHover: (on) => setState(() => _hovered = on ? i : (_hovered == i ? null : _hovered)),
                          ),
                        ),
                      ),
                    ),
                  ),
              ]),
            );
          }),
        const SizedBox(height: 40),
        MagneticButton(label: 'Browse all work', onTap: () => go('/work')),
      ]),
    );
  }
}

class _CollageCard extends StatelessWidget {
  final Project project;
  final bool hovered;
  final ValueChanged<bool> onHover;
  const _CollageCard({required this.project, required this.hovered, required this.onHover});

  @override
  Widget build(BuildContext context) {
    final img = project.images.firstWhere((i) => !i.phone, orElse: () => project.images.first);
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => onHover(true),
      onExit: (_) => onHover(false),
      child: GestureDetector(
        onTap: () => go('/work/${project.slug}'),
        child: Stack(clipBehavior: Clip.none, children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            padding: const EdgeInsets.all(6),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(18),
              boxShadow: [
                BoxShadow(
                  color: (hovered ? project.accent : Colors.black).withValues(alpha: hovered ? 0.4 : 0.14),
                  blurRadius: hovered ? 50 : 24,
                  offset: Offset(0, hovered ? 24 : 10),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(13),
              child: AspectRatio(aspectRatio: 16 / 10, child: Image.asset(project.imagePath(img), fit: BoxFit.cover)),
            ),
          ),
          Positioned(
            left: 14,
            bottom: -16,
            child: AnimatedOpacity(
              opacity: hovered ? 1 : 0,
              duration: const Duration(milliseconds: 200),
              child: AnimatedSlide(
                offset: Offset(0, hovered ? 0 : 0.4),
                duration: const Duration(milliseconds: 250),
                child: Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(100)),
                  child: Text('${project.name}  ↗', style: AppText.body(12, color: Colors.white, weight: FontWeight.w600, height: 1.1)),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

// ──────────────────────────────── Mission ───────────────────────────────

class _Mission extends StatefulWidget {
  const _Mission();
  @override
  State<_Mission> createState() => _MissionState();
}

class _MissionState extends State<_Mission> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final p = repo.profile;
    final wide = Bp.desktop(context);
    final image = MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: AnimatedScale(
          scale: _h ? 1.06 : 1,
          duration: const Duration(milliseconds: 700),
          curve: Curves.easeOutCubic,
          child: Image.asset('assets/images/mission.png', fit: BoxFit.cover),
        ),
      ),
    );
    final words = p.mission.split(' ');
    final text = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Eyebrow('Mission'),
      const SizedBox(height: 24),
      // Word-by-word reveal.
      Wrap(children: [
        for (var i = 0; i < words.length; i++)
          Reveal(
            delay: (i * 45).ms,
            dy: 18,
            child: Text(
              '${words[i]} ',
              style: i == 0
                  ? AppText.serif(Bp.mobile(context) ? 34 : 48)
                  : AppText.display(Bp.mobile(context) ? 30 : 42, weight: FontWeight.w700),
            ),
          ),
      ]),
      const SizedBox(height: 26),
      Text('Believes in contributing back to society: most of what I build is open source, local-first and free of trackers.',
          style: AppText.body(16)),
    ]);
    return Contained(
      child: wide
          ? Row(children: [
              Expanded(child: Reveal(dx: -40, dy: 0, child: image)),
              const SizedBox(width: 70),
              Expanded(child: text),
            ])
          : Column(children: [Reveal(child: image), const SizedBox(height: 40), text]),
    );
  }
}
