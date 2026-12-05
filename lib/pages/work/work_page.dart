import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/config/theme/app_colors.dart';
import '../../core/config/theme/app_theme.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';
import '../../widgets/motion.dart';
import '../../widgets/project_card.dart';
import '../../widgets/site_scaffold.dart';

const _filters = [
  ('all', 'All'),
  ('product', 'Products'),
  ('client', 'Client work'),
  ('venture', 'Ventures'),
  ('experiment', 'Experiments'),
];

class WorkPage extends StatefulWidget {
  const WorkPage({super.key});
  @override
  State<WorkPage> createState() => _WorkPageState();
}

class _WorkPageState extends State<WorkPage> {
  String _filter = 'all';

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.mobile(context);
    final list = repo.projects.where((p) => _filter == 'all' || p.kind == _filter).toList();
    int count(String k) => k == 'all' ? repo.projects.length : repo.projects.where((p) => p.kind == k).length;

    return SiteScaffold(active: '/work', children: [
      Contained(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          SizedBox(height: mobile ? 10 : 40),
          const Eyebrow('Work · 2019 — now').animate().fadeIn(duration: 500.ms),
          const SizedBox(height: 20),
          StaggerText('Different problems.', style: AppText.display(mobile ? 44 : 96), stepMs: 28),
          StaggerText('Different forms.', style: AppText.serif(mobile ? 50 : 108), delay: 400.ms, stepMs: 28),
          const SizedBox(height: 24),
          ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 640),
            child: Text(
              'Desktop apps, a student app, websites for friends and early ventures. Every project lists its real status.',
              style: AppText.body(18),
            ),
          ).animate(delay: 700.ms).fadeIn(duration: 600.ms),
          const SizedBox(height: 48),
          Wrap(spacing: 10, runSpacing: 10, children: [
            for (final (key, label) in _filters)
              _FilterChip(
                label: label,
                count: count(key),
                active: _filter == key,
                onTap: () => setState(() => _filter = key),
              ),
          ]).animate(delay: 850.ms).fadeIn(duration: 600.ms).slideY(begin: 0.3),
          const SizedBox(height: 40),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 450),
            switchInCurve: Curves.easeOutCubic,
            transitionBuilder: (child, a) => FadeTransition(
              opacity: a,
              child: SlideTransition(position: Tween(begin: const Offset(0, 0.03), end: Offset.zero).animate(a), child: child),
            ),
            child: LayoutBuilder(
              key: ValueKey(_filter),
              builder: (context, c) {
                final cols = c.maxWidth < 700 ? 1 : (c.maxWidth < 1100 ? 2 : 3);
                const gap = 24.0;
                final w = math.max(0.0, (c.maxWidth - gap * (cols - 1)) / cols);
                return Wrap(spacing: gap, runSpacing: gap + 8, children: [
                  for (var i = 0; i < list.length; i++)
                    SizedBox(
                      width: w,
                      child: ProjectCard(project: list[i])
                          .animate(delay: (70 * i).ms)
                          .fadeIn(duration: 500.ms)
                          .slideY(begin: 0.12, curve: Curves.easeOutCubic),
                    ),
                ]);
              },
            ),
          ),
        ]),
      ),
    ]);
  }
}

class _FilterChip extends StatefulWidget {
  final String label;
  final int count;
  final bool active;
  final VoidCallback onTap;
  const _FilterChip({required this.label, required this.count, required this.active, required this.onTap});
  @override
  State<_FilterChip> createState() => _FilterChipState();
}

class _FilterChipState extends State<_FilterChip> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final a = widget.active;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 250),
          padding: const EdgeInsets.fromLTRB(18, 11, 11, 11),
          decoration: BoxDecoration(
            color: a ? AppColors.ink : (_h ? AppColors.primarySoft : Colors.white),
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: a ? AppColors.ink : AppColors.line),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            Text(widget.label, style: AppText.body(14.5, color: a ? Colors.white : AppColors.ink, weight: FontWeight.w600, height: 1.1)),
            const SizedBox(width: 10),
            AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: a ? AppColors.primary : AppColors.surfaceMuted,
                borderRadius: BorderRadius.circular(100),
              ),
              child: Text('${widget.count}', style: AppText.body(12, color: a ? Colors.white : AppColors.inkSoft, weight: FontWeight.w700, height: 1.1)),
            ),
          ]),
        ),
      ),
    );
  }
}
