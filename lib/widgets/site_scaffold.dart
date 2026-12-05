import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../core/config/theme/app_colors.dart';
import '../core/config/theme/app_theme.dart';
import '../data/repository.dart';
import 'common.dart';
import 'motion.dart';

const _navItems = [('Home', '/'), ('Work', '/work'), ('About', '/about'), ('Contact', '/contact')];

/// Page shell: glass nav, scroll progress, cursor glow, back-to-top and footer.
class SiteScaffold extends StatefulWidget {
  final String active;
  final List<Widget> children;
  final bool footer;
  const SiteScaffold({super.key, required this.active, required this.children, this.footer = true});

  @override
  State<SiteScaffold> createState() => _SiteScaffoldState();
}

class _SiteScaffoldState extends State<SiteScaffold> {
  final _scroll = ScrollController();
  final _progress = ValueNotifier<double>(0);
  final _pointer = ValueNotifier<Offset?>(null);
  final _scrolled = ValueNotifier<bool>(false);

  @override
  void initState() {
    super.initState();
    _scroll.addListener(() {
      final p = _scroll.position;
      _progress.value = p.maxScrollExtent <= 0 ? 0 : (p.pixels / p.maxScrollExtent).clamp(0, 1);
      _scrolled.value = p.pixels > 40;
    });
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final desktop = !Bp.mobile(context);
    return Scaffold(
      body: MouseRegion(
        onHover: desktop ? (e) => _pointer.value = e.position : null,
        onExit: (_) => _pointer.value = null,
        child: Stack(fit: StackFit.expand, children: [
          // Ambient background blobs.
          const Positioned.fill(child: IgnorePointer(child: _Backdrop())),
          // Cursor glow.
          if (desktop)
            ValueListenableBuilder<Offset?>(
              valueListenable: _pointer,
              builder: (_, p, __) => p == null
                  ? const SizedBox.shrink()
                  : AnimatedPositioned(
                      duration: const Duration(milliseconds: 380),
                      curve: Curves.easeOutCubic,
                      left: p.dx - 260,
                      top: p.dy - 260,
                      child: IgnorePointer(
                        child: Container(
                          width: 520,
                          height: 520,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: RadialGradient(colors: [
                              AppColors.primary.withValues(alpha: 0.16),
                              AppColors.primary.withValues(alpha: 0),
                            ]),
                          ),
                        ),
                      ),
                    ),
            ),
          Positioned.fill(
            child: ScrollConfiguration(
              behavior: ScrollConfiguration.of(context).copyWith(scrollbars: false),
              child: SingleChildScrollView(
                controller: _scroll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const SizedBox(height: 110),
                    ...widget.children,
                    if (widget.footer) const SiteFooter(),
                  ],
                ),
              ),
            ),
          ),
          // Cursor ring that trails the pointer.
          if (desktop)
            ValueListenableBuilder<Offset?>(
              valueListenable: _pointer,
              builder: (_, p, __) => p == null
                  ? const SizedBox.shrink()
                  : AnimatedPositioned(
                      duration: const Duration(milliseconds: 140),
                      curve: Curves.easeOut,
                      left: p.dx - 16,
                      top: p.dy - 16,
                      child: IgnorePointer(
                        child: Container(
                          width: 32,
                          height: 32,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: AppColors.primaryDeep.withValues(alpha: 0.55), width: 1.4),
                          ),
                        ),
                      ),
                    ),
            ),
          // Scroll progress.
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: ValueListenableBuilder<double>(
              valueListenable: _progress,
              builder: (_, v, __) => Align(
                alignment: Alignment.centerLeft,
                child: FractionallySizedBox(
                  widthFactor: v,
                  child: Container(
                    height: 3,
                    decoration: const BoxDecoration(gradient: LinearGradient(colors: [AppColors.primaryDeep, AppColors.primary])),
                  ),
                ),
              ),
            ),
          ),
          Positioned(top: 14, left: 0, right: 0, child: _NavBar(active: widget.active, scrolled: _scrolled)),
          // Back to top.
          Positioned(
            right: 24,
            bottom: 24,
            child: ValueListenableBuilder<double>(
              valueListenable: _progress,
              builder: (_, v, __) => AnimatedScale(
                scale: v > 0.12 ? 1 : 0,
                duration: const Duration(milliseconds: 300),
                curve: Curves.easeOutBack,
                child: _RoundIcon(
                  icon: Icons.arrow_upward_rounded,
                  onTap: () => _scroll.animateTo(0, duration: const Duration(milliseconds: 1100), curve: Curves.easeInOutCubic),
                ),
              ),
            ),
          ),
        ]),
      ),
    );
  }
}

class _Backdrop extends StatelessWidget {
  const _Backdrop();
  @override
  Widget build(BuildContext context) {
    Widget blob(Color c, double size) => Container(
          width: size,
          height: size,
          decoration: BoxDecoration(shape: BoxShape.circle, gradient: RadialGradient(colors: [c, c.withValues(alpha: 0)])),
        );
    return Stack(children: [
      Positioned(top: -220, right: -160, child: blob(AppColors.primary.withValues(alpha: 0.18), 640)),
      Positioned(top: 380, left: -260, child: blob(const Color(0xFF7A86FF).withValues(alpha: 0.08), 620)),
    ]);
  }
}

class _RoundIcon extends StatefulWidget {
  final IconData icon;
  final VoidCallback onTap;
  const _RoundIcon({required this.icon, required this.onTap});
  @override
  State<_RoundIcon> createState() => _RoundIconState();
}

class _RoundIconState extends State<_RoundIcon> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          width: 52,
          height: 52,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: _h ? AppColors.primary : AppColors.ink,
            boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.18), blurRadius: 20, offset: const Offset(0, 8))],
          ),
          child: Icon(widget.icon, color: Colors.white),
        ),
      ),
    );
  }
}

class _NavBar extends StatelessWidget {
  final String active;
  final ValueNotifier<bool> scrolled;
  const _NavBar({required this.active, required this.scrolled});

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.mobile(context);
    return Contained(
      child: ValueListenableBuilder<bool>(
        valueListenable: scrolled,
        builder: (_, s, child) => ClipRRect(
          borderRadius: BorderRadius.circular(100),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
              decoration: BoxDecoration(
                color: Colors.white.withValues(alpha: s ? 0.78 : 0.5),
                borderRadius: BorderRadius.circular(100),
                border: Border.all(color: AppColors.line.withValues(alpha: s ? 1 : 0.6)),
              ),
              child: child,
            ),
          ),
        ),
        child: Row(children: [
          GestureDetector(
            onTap: () => go('/'),
            child: MouseRegion(
              cursor: SystemMouseCursors.click,
              child: Row(children: [
                ClipOval(child: Image.asset('assets/logo/logo.png', width: 38, height: 38)),
                const SizedBox(width: 10),
                Text('Abhay Gaur', style: AppText.display(17, weight: FontWeight.w700)),
              ]),
            ),
          ),
          const Spacer(),
          if (!mobile) ...[
            for (final (label, route) in _navItems) _NavLink(label: label, route: route, active: active == route),
            const SizedBox(width: 8),
            _ResumeButton(),
          ] else
            IconButton(
              onPressed: () => _openMenu(context),
              icon: const Icon(Icons.menu_rounded, color: AppColors.ink),
            ),
        ]),
      ),
    );
  }

  void _openMenu(BuildContext context) {
    showGeneralDialog(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'menu',
      barrierColor: Colors.black.withValues(alpha: 0.2),
      transitionDuration: const Duration(milliseconds: 380),
      pageBuilder: (ctx, _, __) => Material(
        color: AppColors.ink,
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Row(children: [
                Text('MENU', style: AppText.label(color: AppColors.primary)),
                const Spacer(),
                IconButton(onPressed: () => Navigator.pop(ctx), icon: const Icon(Icons.close_rounded, color: Colors.white)),
              ]),
              const Spacer(),
              for (var i = 0; i < _navItems.length; i++)
                GestureDetector(
                  onTap: () {
                    Navigator.pop(ctx);
                    go(_navItems[i].$2);
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 8),
                    child: Text(
                      _navItems[i].$1,
                      style: _navItems[i].$2 == active
                          ? AppText.serif(54)
                          : AppText.display(50, color: Colors.white),
                    ),
                  ),
                ).animate(delay: (80 * i + 120).ms).fadeIn(duration: 400.ms).slideX(begin: 0.2, curve: Curves.easeOutCubic),
              const Spacer(),
              Text(repo.profile.email, style: AppText.body(15, color: Colors.white70)),
            ]),
          ),
        ),
      ),
      transitionBuilder: (ctx, a, _, child) => SlideTransition(
        position: Tween(begin: const Offset(0, -1), end: Offset.zero).animate(CurvedAnimation(parent: a, curve: Curves.easeOutCubic)),
        child: child,
      ),
    );
  }
}

class _NavLink extends StatefulWidget {
  final String label, route;
  final bool active;
  const _NavLink({required this.label, required this.route, required this.active});
  @override
  State<_NavLink> createState() => _NavLinkState();
}

class _NavLinkState extends State<_NavLink> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final on = widget.active || _h;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: () => go(widget.route),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: const EdgeInsets.symmetric(horizontal: 2),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: widget.active ? AppColors.ink : (_h ? AppColors.primarySoft : Colors.transparent),
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(
            widget.label,
            style: AppText.body(14.5, color: widget.active ? Colors.white : (on ? AppColors.ink : AppColors.inkSoft), weight: FontWeight.w600, height: 1.1),
          ),
        ),
      ),
    );
  }
}

class _ResumeButton extends StatefulWidget {
  @override
  State<_ResumeButton> createState() => _ResumeButtonState();
}

class _ResumeButtonState extends State<_ResumeButton> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: () => openUrl(resumeUrl),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          decoration: BoxDecoration(
            color: _h ? AppColors.primaryDeep : AppColors.primary,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Row(children: [
            Text('Resume', style: AppText.body(14.5, color: Colors.white, weight: FontWeight.w600, height: 1.1)),
            const SizedBox(width: 6),
            const Icon(Icons.download_rounded, size: 16, color: Colors.white),
          ]),
        ),
      ),
    );
  }
}

/// Closing call to action + links, shared by every page.
class SiteFooter extends StatelessWidget {
  const SiteFooter({super.key});

  @override
  Widget build(BuildContext context) {
    final p = repo.profile;
    final mobile = Bp.mobile(context);
    return Container(
      margin: EdgeInsets.fromLTRB(Bp.gutter(context) / 2, 120, Bp.gutter(context) / 2, Bp.gutter(context) / 2),
      padding: EdgeInsets.symmetric(vertical: mobile ? 56 : 96),
      decoration: BoxDecoration(color: AppColors.ink, borderRadius: BorderRadius.circular(mobile ? 28 : 44)),
      child: Contained(
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Reveal(child: Eyebrow("What's next?", color: AppColors.primary)),
          const SizedBox(height: 22),
          Reveal(
            delay: 100.ms,
            child: Text.rich(TextSpan(children: [
              TextSpan(text: "Let's build something\n", style: AppText.display(mobile ? 40 : 88, color: Colors.white)),
              TextSpan(text: 'meaningful.', style: AppText.serif(mobile ? 46 : 100)),
            ])),
          ),
          const SizedBox(height: 36),
          Reveal(
            delay: 200.ms,
            child: Wrap(spacing: 14, runSpacing: 14, children: [
              MagneticButton(label: 'Say hello', color: AppColors.primary, onTap: () => go('/contact')),
              _FooterIcon(svg: 'assets/icons/mdi_github.svg', label: 'GitHub', onTap: () => openUrl(p.github)),
              _FooterIcon(svg: 'assets/icons/mdi_linkedin.svg', label: 'LinkedIn', onTap: () => openUrl(p.linkedin)),
              _FooterIcon(icon: Icons.mail_outline_rounded, label: 'Email', onTap: () => openUrl('mailto:${p.email}')),
              _FooterIcon(icon: Icons.description_outlined, label: 'Resume', onTap: () => openUrl(resumeUrl)),
            ]),
          ),
          const SizedBox(height: 70),
          Container(height: 1, color: Colors.white12),
          const SizedBox(height: 24),
          Wrap(spacing: 24, runSpacing: 10, alignment: WrapAlignment.spaceBetween, children: [
            Text('© ${DateTime.now().year} ${p.name} · Founder, ${p.studio}', style: AppText.body(13, color: Colors.white54)),
            GestureDetector(
              onTap: () => openUrl(p.studioUrl),
              child: MouseRegion(
                cursor: SystemMouseCursors.click,
                child: Text('Crafted with Flutter · Visit the studio ↗', style: AppText.body(13, color: AppColors.primary)),
              ),
            ),
          ]),
        ]),
      ),
    );
  }
}

class _FooterIcon extends StatefulWidget {
  final String? svg;
  final IconData? icon;
  final String label;
  final VoidCallback onTap;
  const _FooterIcon({this.svg, this.icon, required this.label, required this.onTap});
  @override
  State<_FooterIcon> createState() => _FooterIconState();
}

class _FooterIconState extends State<_FooterIcon> {
  bool _h = false;
  @override
  Widget build(BuildContext context) {
    final fg = _h ? AppColors.ink : Colors.white;
    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _h = true),
      onExit: (_) => setState(() => _h = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
          decoration: BoxDecoration(
            color: _h ? Colors.white : Colors.transparent,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: Colors.white24),
          ),
          child: Row(mainAxisSize: MainAxisSize.min, children: [
            if (widget.svg != null)
              SvgPicture.asset(widget.svg!, width: 18, height: 18, colorFilter: ColorFilter.mode(fg, BlendMode.srcIn))
            else
              Icon(widget.icon, size: 18, color: fg),
            const SizedBox(width: 8),
            Text(widget.label, style: AppText.body(14.5, color: fg, weight: FontWeight.w600, height: 1.1)),
          ]),
        ),
      ),
    );
  }
}
