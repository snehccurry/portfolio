import 'package:flutter/material.dart';

import '../core/config/theme/app_colors.dart';
import '../core/config/theme/app_theme.dart';
import '../data/models.dart';
import 'common.dart';
import 'motion.dart';

/// Grid card: tilting mockup, accent wash, name + tagline, arrow button.
class ProjectCard extends StatelessWidget {
  final Project project;
  const ProjectCard({super.key, required this.project});

  @override
  Widget build(BuildContext context) {
    final p = project;
    return TiltCard(
      maxTilt: 0.09,
      onTap: () => go('/work/${p.slug}'),
      builder: (context, hover) => AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: hover ? p.accent.withValues(alpha: 0.5) : AppColors.line),
          boxShadow: [
            BoxShadow(
              color: (hover ? p.accent : Colors.black).withValues(alpha: hover ? 0.22 : 0.05),
              blurRadius: hover ? 40 : 20,
              offset: Offset(0, hover ? 20 : 8),
            ),
          ],
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.all(10),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: AspectRatio(
                aspectRatio: 16 / 10.5,
                child: Container(
                  color: p.accent.withValues(alpha: 0.12),
                  child: AnimatedScale(
                    scale: hover ? 1.07 : 1.0,
                    duration: const Duration(milliseconds: 600),
                    curve: Curves.easeOutCubic,
                    child: _CoverImage(project: p),
                  ),
                ),
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 10, 18, 22),
            child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Container(width: 8, height: 8, decoration: BoxDecoration(color: p.accent, shape: BoxShape.circle)),
                    const SizedBox(width: 8),
                    Flexible(child: Text('${p.category} · ${p.status}'.toUpperCase(), style: AppText.label(size: 10.5), overflow: TextOverflow.ellipsis)),
                  ]),
                  const SizedBox(height: 10),
                  Text(p.name, style: AppText.display(26, weight: FontWeight.w700)),
                  const SizedBox(height: 4),
                  Text(p.tagline, style: AppText.serif(20, color: AppColors.inkSoft), maxLines: 2),
                ]),
              ),
              const SizedBox(width: 12),
              AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: 46,
                height: 46,
                decoration: BoxDecoration(shape: BoxShape.circle, color: hover ? p.accent : AppColors.surfaceMuted),
                child: AnimatedRotation(
                  turns: hover ? 0 : -0.125,
                  duration: const Duration(milliseconds: 300),
                  child: Icon(Icons.arrow_forward_rounded, color: hover ? Colors.white : AppColors.ink),
                ),
              ),
            ]),
          ),
        ]),
      ),
    );
  }
}

/// Picks a landscape image as the cover where possible.
class _CoverImage extends StatelessWidget {
  final Project project;
  const _CoverImage({required this.project});

  @override
  Widget build(BuildContext context) {
    final img = project.images.firstWhere((i) => !i.phone, orElse: () => project.images.first);
    return Image.asset(project.imagePath(img), fit: BoxFit.cover, filterQuality: FilterQuality.medium);
  }
}
