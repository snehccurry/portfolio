import 'dart:ui';

import '../core/config/theme/app_colors.dart';

class ProjectImage {
  final String file;
  final String caption;
  final bool phone;
  const ProjectImage({required this.file, required this.caption, this.phone = false});

  factory ProjectImage.fromJson(Map<String, dynamic> j) =>
      ProjectImage(file: j['file'], caption: j['caption'] ?? '', phone: j['phone'] == true);
}

class ProjectLink {
  final String label;
  final String url;
  const ProjectLink(this.label, this.url);
}

class Project {
  final String slug, name, tagline, category, kind, status, summary, description, problem, approach;
  final List<String> platforms, features, stack;
  final List<ProjectLink> links;
  final List<ProjectImage> images;
  final Color accent;
  final bool featured;

  const Project({
    required this.slug,
    required this.name,
    required this.tagline,
    required this.category,
    required this.kind,
    required this.status,
    required this.summary,
    required this.description,
    required this.problem,
    required this.approach,
    required this.platforms,
    required this.features,
    required this.stack,
    required this.links,
    required this.images,
    required this.accent,
    required this.featured,
  });

  String imagePath(ProjectImage img) => 'assets/projects/$slug/${img.file}';
  String get cover => imagePath(images.first);

  factory Project.fromJson(Map<String, dynamic> j) {
    List<String> strs(String k) => (j[k] as List? ?? []).map((e) => e.toString()).toList();
    return Project(
      slug: j['slug'],
      name: j['name'],
      tagline: j['tagline'] ?? '',
      category: j['category'] ?? '',
      kind: j['kind'] ?? 'product',
      status: j['status'] ?? '',
      summary: j['summary'] ?? '',
      description: j['description'] ?? '',
      problem: j['problem'] ?? '',
      approach: j['approach'] ?? '',
      platforms: strs('platforms'),
      features: strs('features'),
      stack: strs('stack'),
      links: (j['links'] as List? ?? []).map((l) => ProjectLink(l['label'], l['url'])).toList(),
      images: (j['images'] as List? ?? []).map((i) => ProjectImage.fromJson(i)).toList(),
      accent: AppColors.fromHex(j['accent'] ?? '#D0A05F'),
      featured: j['featured'] == true,
    );
  }
}

class Stat {
  final int value;
  final String suffix, label;
  const Stat(this.value, this.suffix, this.label);
}

class SkillGroup {
  final String group;
  final List<String> items;
  const SkillGroup(this.group, this.items);
}

class TimelineEntry {
  final String year, title, body;
  const TimelineEntry(this.year, this.title, this.body);
}

class Profile {
  final String name, role, studio, studioUrl, tagline, mission, email, github, linkedin;
  final List<String> roles;
  final List<Stat> stats;
  final List<SkillGroup> skills;
  final List<TimelineEntry> timeline;

  const Profile({
    required this.name,
    required this.role,
    required this.studio,
    required this.studioUrl,
    required this.tagline,
    required this.mission,
    required this.email,
    required this.github,
    required this.linkedin,
    required this.roles,
    required this.stats,
    required this.skills,
    required this.timeline,
  });

  factory Profile.fromJson(Map<String, dynamic> j) => Profile(
        name: j['name'],
        role: j['role'],
        studio: j['studio'],
        studioUrl: j['studioUrl'],
        tagline: j['tagline'],
        mission: j['mission'],
        email: j['email'],
        github: j['github'],
        linkedin: j['linkedin'],
        roles: (j['roles'] as List).cast<String>(),
        stats: (j['stats'] as List).map((s) => Stat(s['value'], s['suffix'] ?? '', s['label'])).toList(),
        skills: (j['skills'] as List).map((s) => SkillGroup(s['group'], (s['items'] as List).cast<String>())).toList(),
        timeline: (j['timeline'] as List).map((t) => TimelineEntry(t['year'], t['title'], t['body'])).toList(),
      );
}
