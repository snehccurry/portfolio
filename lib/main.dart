import 'dart:async';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:visibility_detector/visibility_detector.dart';

import 'core/config/theme/app_theme.dart';
import 'data/repository.dart';
import 'pages/about/about_page.dart';
import 'pages/contact/contact_page.dart';
import 'pages/home/home_page.dart';
import 'pages/not_found/not_found_page.dart';
import 'pages/project/project_page.dart';
import 'pages/work/work_page.dart';

GetPage _page(String name, Widget Function() builder, {List<GetMiddleware>? middlewares}) => GetPage(
      name: name,
      page: builder,
      middlewares: middlewares ?? const [],
      transition: Transition.fadeIn,
      transitionDuration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );

final _pages = [
  _page('/', () => const HomePage(), middlewares: [_UnknownRouteGuard()]),
  _page('/work', () => const WorkPage()),
  _page('/work/:slug', () => const ProjectPage()),
  _page('/about', () => const AboutPage()),
  _page('/contact', () => const ContactPage()),
];
/// GetX matches every path against '/' as a parent, so unknown paths would
/// land on Home. Send anything that resolved to '/' but isn't '/' to the 404.
class _UnknownRouteGuard extends GetMiddleware {
  @override
  FutureOr<RouteDecoder?> redirectDelegate(RouteDecoder route) {
    final path = route.pageSettings?.uri.path ?? '/';
    if (path.isEmpty || path == '/') return route;
    return RouteDecoder.fromRoute('/404');
  }
}

final _notFound = _page('/404', () => const NotFoundPage());

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  VisibilityDetectorController.instance.updateInterval = const Duration(milliseconds: 60);
  await PortfolioRepository.load();
  // GetX 5 switches web to path URLs unless asked not to. Hash URLs
  // (/#/work/madhura) deep-link on any static host without rewrites.
  final delegate = GetDelegate(
    pages: _pages,
    notFoundRoute: _notFound,
    showHashOnUrl: true,
  );
  runApp(PortfolioApp(delegate: delegate));
}

class PortfolioApp extends StatelessWidget {
  final GetDelegate delegate;
  const PortfolioApp({super.key, required this.delegate});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp.router(
      title: 'Abhay Gaur — Portfolio',
      debugShowCheckedModeBanner: false,
      theme: themeDataLight,
      routerDelegate: delegate,
      getPages: _pages,
      unknownRoute: _notFound,
    );
  }
}
