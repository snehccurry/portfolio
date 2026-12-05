import 'dart:convert';

import 'package:flutter/services.dart';

import 'models.dart';

/// Loads the shared portfolio content (assets/data/projects.json) once at startup.
class PortfolioRepository {
  PortfolioRepository._(this.profile, this.projects);

  static late PortfolioRepository instance;

  final Profile profile;
  final List<Project> projects;

  static Future<void> load() async {
    final raw = await rootBundle.loadString('assets/data/projects.json');
    final json = jsonDecode(raw) as Map<String, dynamic>;
    instance = PortfolioRepository._(
      Profile.fromJson(json['profile']),
      (json['projects'] as List).map((p) => Project.fromJson(p)).toList(),
    );
  }

  List<Project> get featured => projects.where((p) => p.featured).toList();

  Project? bySlug(String? slug) {
    for (final p in projects) {
      if (p.slug == slug) return p;
    }
    return null;
  }

  Project neighbour(Project p, int step) {
    final i = projects.indexOf(p);
    return projects[(i + step) % projects.length];
  }
}

PortfolioRepository get repo => PortfolioRepository.instance;
