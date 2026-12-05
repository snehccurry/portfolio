import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:visibility_detector/visibility_detector.dart';

import '../../core/config/theme/app_colors.dart';
import '../../core/config/theme/app_theme.dart';
import '../../data/models.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';
import '../../widgets/motion.dart';
import '../../widgets/site_scaffold.dart';

const _traits = [
  ('assets/icons/coder.png', 'Software developer', 'Flutter, Python and the web. I like owning a product end to end.'),
  ('assets/icons/brain.png', 'Problem solver', 'I start from a small, repeated frustration and build the tool that removes it.'),
  ('assets/icons/globe.png', 'Open-source contributor', 'Most of my apps are MIT-licensed, local-first and free of trackers.'),
  ('assets/icons/basketball_player.png', 'Basketball hooper', 'Courts are where I think best. And lose most gracefully.'),
  ('assets/icons/coffee.png', 'Cafe-hopper', 'Always. Half of these apps were planned over a cold coffee.'),
];

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = repo.profile;
    final mobile = Bp.mobile(context);
    final wide = Bp.desktop(context);

    final intro = Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      const Eyebrow('About').animate().fadeIn(),
      const SizedBox(height: 20),
      StaggerText('Hi, I’m Abhay.', style: AppText.display(mobile ? 50 : 100), stepMs: 35),
      Text('I build useful things.', style: AppText.serif(mobile ? 36 : 64)).animate(delay: 500.ms).fadeIn(duration: 700.ms).slideX(begin: -0.05),
      const SizedBox(height: 28),
      Text(
        'I’m a software developer and the founder of ${p.studio}, an independent studio for products, experiments '
        'and websites built for other people. I design and build everything you see here myself: desktop apps in '
        'Python and Qt, mobile apps in Flutter, and websites in React and TypeScript.',
        style: AppText.body(18, color: AppColors.ink),
      ).animate(delay: 700.ms).fadeIn(duration: 700.ms),
      const SizedBox(height: 18),
      Text(
        'I care about calm software: apps that respect attention, keep data on your device and say plainly what they do.',
        style: AppText.body(17),
      ).animate(delay: 800.ms).fadeIn(duration: 700.ms),
      const SizedBox(height: 32),
      Wrap(spacing: 12, runSpacing: 12, children: [
        MagneticButton(label: 'Download resume', icon: Icons.download_rounded, onTap: () => openUrl(resumeUrl)),
        MagneticButton(label: 'Visit ${p.studio}', dark: false, icon: Icons.arrow_outward_rounded, onTap: () => openUrl(p.studioUrl)),
      ]).animate(delay: 900.ms).fadeIn(duration: 600.ms),
    ]);

    final photo = Reveal(
      dy: 60,
      child: TiltCard(
        maxTilt: 0.12,
        builder: (_, h) => AnimatedContainer(
          duration: const Duration(milliseconds: 400),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(32),
            boxShadow: [BoxShadow(color: AppColors.primary.withValues(alpha: h ? 0.45 : 0.25), blurRadius: 70, offset: const Offset(0, 30))],
          ),
          child: ClipRRect(borderRadius: BorderRadius.circular(32), child: Image.asset('assets/images/abhay.png', fit: BoxFit.cover)),
        ),
      ),
    );

    return SiteScaffold(active: '/about', children: [
      Contained(
        child: Padding(
          padding: EdgeInsets.only(top: mobile ? 10 : 40),
          child: wide
              ? Row(crossAxisAlignment: CrossAxisAlignment.center, children: [
                  Expanded(flex: 6, child: intro),
                  const SizedBox(width: 70),
                  Expanded(flex: 5, child: photo),
                ])
              : Column(children: [intro, const SizedBox(height: 50), photo]),
        ),
      ),
      const SizedBox(height: 130),
      const _Traits(),
      const SizedBox(height: 130),
      _Timeline(entries: p.timeline),
      const SizedBox(height: 130),
      _Skills(groups: p.skills),
      const SizedBox(height: 130),
      const _Studio(),
    ]);
  }
}

class _Traits extends StatelessWidget {
  const _Traits();
  @override
  Widget build(BuildContext context) {
    return Contained(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Reveal(child: SectionTitle(eyebrow: 'In five words', bold: 'A little about ', serif: 'me.')),
        const SizedBox(height: 40),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth < 700 ? 1 : (c.maxWidth < 1100 ? 2 : 5);
          final w = math.max(0.0, (c.maxWidth - 16 * (cols - 1)) / cols);
          return Wrap(spacing: 16, runSpacing: 16, children: [
            for (var i = 0; i < _traits.length; i++)
              SizedBox(width: w, child: Reveal(delay: (i * 90).ms, child: _TraitCard(trait: _traits[i]))),
          ]);
        }),
      ]),
    );
  }
}

class _TraitCard extends StatefulWidget {
  final (String, String, String) trait;
  const _TraitCard({required this.trait});
  @override
  State<_TraitCard> createState() => _TraitCardState();
}

class _TraitCardState extends State<_TraitCard> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final (icon, title, body) = widget.trait;
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        height: 250,
        padding: const EdgeInsets.all(24),
        transform: Matrix4.translationValues(0, _h ? -8 : 0, 0),
        decoration: BoxDecoration(
          color: _h ? AppColors.ink : Colors.white,
          borderRadius: BorderRadius.circular(26),
          border: Border.all(color: AppColors.line),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          AnimatedRotation(
            turns: _h ? -0.04 : 0,
            duration: const Duration(milliseconds: 300),
            child: AnimatedScale(
              scale: _h ? 1.15 : 1,
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              child: Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(color: _h ? AppColors.primary : AppColors.primarySoft, shape: BoxShape.circle),
                child: Image.asset(icon, width: 30, height: 30),
              ),
            ),
          ),
          const Spacer(),
          Text(title, style: AppText.display(21, weight: FontWeight.w700, color: _h ? Colors.white : AppColors.ink)),
          const SizedBox(height: 8),
          Text(body, style: AppText.body(14, color: _h ? Colors.white70 : AppColors.inkSoft, height: 1.5)),
        ]),
      ),
    );
  }
}

class _Timeline extends StatelessWidget {
  final List<TimelineEntry> entries;
  const _Timeline({required this.entries});
  @override
  Widget build(BuildContext context) {
    final mobile = Bp.mobile(context);
    return Contained(
      maxWidth: 1000,
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Reveal(child: SectionTitle(eyebrow: 'The journey', bold: 'From one script ', serif: 'to a studio.')),
        const SizedBox(height: 50),
        for (var i = 0; i < entries.length; i++)
          _TimelineRow(entry: entries[i], last: i == entries.length - 1, mobile: mobile),
      ]),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  final TimelineEntry entry;
  final bool last, mobile;
  const _TimelineRow({required this.entry, required this.last, required this.mobile});

  @override
  Widget build(BuildContext context) {
    final yearW = mobile ? 0.0 : 150.0;
    return Stack(children: [
      if (!last) Positioned(left: yearW + 19, top: 22, bottom: 0, width: 2, child: _GrowLine()),
      Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        if (!mobile)
          SizedBox(
            width: yearW,
            child: Reveal(dx: -30, dy: 0, child: Text(entry.year, style: AppText.serif(26, color: AppColors.primaryDeep))),
          ),
        SizedBox(
          width: 40,
          child: Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Center(
              child: Reveal(
                dy: 0,
                child: Container(
                  width: 18,
                  height: 18,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary,
                    border: Border.all(color: AppColors.primarySoft, width: 4),
                  ),
                ),
              ),
            ),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Padding(
            padding: const EdgeInsets.only(bottom: 46),
            child: Reveal(
              dx: 40,
              dy: 0,
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                if (mobile) ...[Text(entry.year, style: AppText.serif(22, color: AppColors.primaryDeep)), const SizedBox(height: 4)],
                Text(entry.title, style: AppText.display(mobile ? 24 : 30, weight: FontWeight.w700)),
                const SizedBox(height: 10),
                Text(entry.body, style: AppText.body(16)),
              ]),
            ),
          ),
        ),
      ]),
    ]);
  }
}

class _GrowLine extends StatefulWidget {
  @override
  State<_GrowLine> createState() => _GrowLineState();
}

/// Timeline segment that draws itself downward once it scrolls into view.
class _GrowLineState extends State<_GrowLine> {
  late final Key _key = Key('line-${identityHashCode(this)}');
  bool _shown = false;
  @override
  Widget build(BuildContext context) {
    return VisibilityDetector(
      key: _key,
      onVisibilityChanged: (i) {
        if (!_shown && i.visibleFraction > 0.2 && mounted) setState(() => _shown = true);
      },
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: _shown ? 1 : 0),
        duration: const Duration(milliseconds: 1200),
        curve: Curves.easeInOutCubic,
        builder: (_, t, __) => Align(
          alignment: Alignment.topCenter,
          child: FractionallySizedBox(
            heightFactor: t,
            child: Container(
              width: 2,
              decoration: const BoxDecoration(
                gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [AppColors.primary, AppColors.line]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Skills extends StatelessWidget {
  final List<SkillGroup> groups;
  const _Skills({required this.groups});
  @override
  Widget build(BuildContext context) {
    return Contained(
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Reveal(child: SectionTitle(eyebrow: 'Toolbox', bold: 'What I ', serif: 'work with.')),
        const SizedBox(height: 40),
        LayoutBuilder(builder: (context, c) {
          final cols = c.maxWidth < 700 ? 1 : (c.maxWidth < 1100 ? 2 : 4);
          final w = math.max(0.0, (c.maxWidth - 16 * (cols - 1)) / cols);
          return Wrap(spacing: 16, runSpacing: 16, children: [
            for (var i = 0; i < groups.length; i++)
              SizedBox(
                width: w,
                child: Reveal(
                  delay: (i * 100).ms,
                  child: Container(
                    padding: const EdgeInsets.all(26),
                    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(26), border: Border.all(color: AppColors.line)),
                    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Text(groups[i].group, style: AppText.serif(32, color: AppColors.primaryDeep)),
                      const SizedBox(height: 18),
                      Wrap(spacing: 8, runSpacing: 8, children: [for (final s in groups[i].items) _SkillChip(s)]),
                    ]),
                  ),
                ),
              ),
          ]);
        }),
      ]),
    );
  }
}

class _SkillChip extends StatefulWidget {
  final String text;
  const _SkillChip(this.text);
  @override
  State<_SkillChip> createState() => _SkillChipState();
}

class _SkillChipState extends State<_SkillChip> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
        transform: Matrix4.translationValues(0, _h ? -3 : 0, 0),
        decoration: BoxDecoration(
          color: _h ? AppColors.primary : AppColors.surfaceMuted,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(widget.text, style: AppText.body(14, color: _h ? Colors.white : AppColors.ink, weight: FontWeight.w500, height: 1.1)),
      ),
    );
  }
}

class _Studio extends StatelessWidget {
  const _Studio();
  @override
  Widget build(BuildContext context) {
    final p = repo.profile;
    final longai = repo.bySlug('longai');
    final mobile = Bp.mobile(context);
    final info = Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisSize: MainAxisSize.min, children: [
      Eyebrow('The studio', color: AppColors.primary),
      const SizedBox(height: 20),
      Text(p.studio, style: AppText.display(mobile ? 36 : 56, color: Colors.white)),
      Text('Ideas into useful things.', style: AppText.serif(mobile ? 28 : 40)),
      const SizedBox(height: 18),
      Text(
        'My independent studio: a home for products, experiments and ventures, and for websites I build for other people. '
        'Every project on its site carries an honest status.',
        style: AppText.body(16, color: Colors.white70),
      ),
      const SizedBox(height: 26),
      MagneticButton(label: 'Read the case study', color: AppColors.primary, onTap: () => go('/work/longai')),
    ]);
    return Contained(
      child: Reveal(
        child: TiltCard(
          maxTilt: 0.04,
          radius: BorderRadius.circular(36),
          onTap: () => go('/work/longai'),
          builder: (_, h) {
            final shot = longai == null
                ? null
                : ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: AnimatedScale(
                      scale: h ? 1.05 : 1,
                      duration: const Duration(milliseconds: 600),
                      child: Image.asset(longai.cover, fit: BoxFit.cover),
                    ),
                  );
            return Container(
            padding: EdgeInsets.all(mobile ? 24 : 50),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(36),
              gradient: const LinearGradient(colors: [Color(0xFF1B1813), Color(0xFF2B2418)]),
            ),
            child: Bp.desktop(context)
                ? Row(children: [Expanded(child: info), const SizedBox(width: 40), if (shot != null) Expanded(child: shot)])
                : Column(crossAxisAlignment: CrossAxisAlignment.start, children: [info, const SizedBox(height: 30), if (shot != null) shot]),
            );
          },
        ),
      ),
    );
  }
}
