import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../core/config/theme/app_colors.dart';
import '../../core/config/theme/app_theme.dart';
import '../../data/repository.dart';
import '../../widgets/common.dart';
import '../../widgets/motion.dart';
import '../../widgets/site_scaffold.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  @override
  Widget build(BuildContext context) {
    final p = repo.profile;
    final mobile = Bp.mobile(context);
    final wide = Bp.desktop(context);

    final channels = Column(children: [
      _ChannelCard(
        title: 'Email',
        value: p.email,
        icon: const Icon(Icons.mail_outline_rounded, color: AppColors.ink),
        onTap: () => openUrl('mailto:${p.email}'),
        copy: p.email,
      ),
      _ChannelCard(
        title: 'GitHub',
        value: 'github.com/snehccurry',
        icon: SvgPicture.asset('assets/icons/mdi_github.svg', width: 22),
        onTap: () => openUrl(p.github),
      ),
      _ChannelCard(
        title: 'LinkedIn',
        value: 'in/connectwithabhay',
        icon: SvgPicture.asset('assets/icons/mdi_linkedin.svg', width: 22),
        onTap: () => openUrl(p.linkedin),
      ),
      _ChannelCard(
        title: 'Resume',
        value: 'Download the PDF',
        icon: const Icon(Icons.description_outlined, color: AppColors.ink),
        onTap: () => openUrl(resumeUrl),
      ),
      _ChannelCard(
        title: p.studio,
        value: 'longai-industries.pages.dev',
        icon: Image.asset('assets/logo/logo.png', width: 24),
        onTap: () => openUrl(p.studioUrl),
      ),
    ]);

    return SiteScaffold(
      active: '/contact',
      footer: false,
      children: [
        Contained(
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            SizedBox(height: mobile ? 10 : 40),
            const Eyebrow('Contact').animate().fadeIn(),
            const SizedBox(height: 20),
            StaggerText('Let’s build', style: AppText.display(mobile ? 50 : 110), stepMs: 35),
            StaggerText('something meaningful.', style: AppText.serif(mobile ? 44 : 104), delay: 350.ms, stepMs: 25),
            const SizedBox(height: 24),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 620),
              child: Text('Open to collaborations, ambitious projects and opportunities that create real impact. I usually reply within a day or two.',
                  style: AppText.body(18)),
            ).animate(delay: 700.ms).fadeIn(duration: 600.ms),
            const SizedBox(height: 60),
            wide
                ? Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Expanded(flex: 5, child: Reveal(child: channels)),
                    const SizedBox(width: 30),
                    Expanded(flex: 6, child: Reveal(delay: 150.ms, child: const _MessageForm())),
                  ])
                : Column(children: [Reveal(child: channels), const SizedBox(height: 20), const Reveal(child: _MessageForm())]),
            const SizedBox(height: 120),
          ]),
        ),
      ],
    );
  }
}

class _ChannelCard extends StatefulWidget {
  final String title, value;
  final Widget icon;
  final VoidCallback onTap;
  final String? copy;
  const _ChannelCard({required this.title, required this.value, required this.icon, required this.onTap, this.copy});
  @override
  State<_ChannelCard> createState() => _ChannelCardState();
}

class _ChannelCardState extends State<_ChannelCard> {
  bool _h = false;
  bool _copied = false;

  Future<void> _copy() async {
    await Clipboard.setData(ClipboardData(text: widget.copy!));
    if (!mounted) return;
    setState(() => _copied = true);
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(
      behavior: SnackBarBehavior.floating,
      backgroundColor: AppColors.ink,
      width: 320,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(100)),
      content: Row(children: [
        const Icon(Icons.check_circle_rounded, color: AppColors.primary),
        const SizedBox(width: 10),
        Text('Email copied to clipboard', style: AppText.body(14, color: Colors.white, weight: FontWeight.w600)),
      ]),
    ));
    Future.delayed(const Duration(seconds: 2), () {
      if (mounted) setState(() => _copied = false);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: MouseRegion(
        cursor: SystemMouseCursors.click,
        onEnter: (_) => setState(() => _h = true),
        onExit: (_) => setState(() => _h = false),
        child: GestureDetector(
          onTap: widget.onTap,
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 250),
            padding: const EdgeInsets.all(18),
            transform: Matrix4.translationValues(_h ? 8 : 0, 0, 0),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(22),
              border: Border.all(color: _h ? AppColors.primary : AppColors.line),
              boxShadow: [if (_h) BoxShadow(color: AppColors.primary.withValues(alpha: 0.2), blurRadius: 30, offset: const Offset(0, 12))],
            ),
            child: Row(children: [
              AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                width: 50,
                height: 50,
                alignment: Alignment.center,
                decoration: BoxDecoration(color: _h ? AppColors.primarySoft : AppColors.surfaceMuted, borderRadius: BorderRadius.circular(16)),
                child: widget.icon,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(widget.title.toUpperCase(), style: AppText.label(size: 11)),
                  const SizedBox(height: 4),
                  Text(widget.value, style: AppText.body(16, color: AppColors.ink, weight: FontWeight.w600, height: 1.3), overflow: TextOverflow.ellipsis),
                ]),
              ),
              if (widget.copy != null)
                IconButton(
                  tooltip: 'Copy',
                  onPressed: _copy,
                  icon: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 200),
                    child: Icon(_copied ? Icons.check_rounded : Icons.copy_rounded, key: ValueKey(_copied), color: _copied ? Colors.green : AppColors.inkSoft),
                  ),
                )
              else
                AnimatedRotation(
                  turns: _h ? 0 : -0.125,
                  duration: const Duration(milliseconds: 250),
                  child: const Icon(Icons.arrow_forward_rounded, color: AppColors.inkSoft),
                ),
            ]),
          ),
        ),
      ),
    );
  }
}

class _MessageForm extends StatefulWidget {
  const _MessageForm();
  @override
  State<_MessageForm> createState() => _MessageFormState();
}

class _MessageFormState extends State<_MessageForm> {
  final _name = TextEditingController();
  final _subject = TextEditingController();
  final _message = TextEditingController();
  final _form = GlobalKey<FormState>();
  String _topic = 'A project';

  static const _topics = ['A project', 'A job', 'Collaboration', 'Just saying hi'];

  @override
  void dispose() {
    _name.dispose();
    _subject.dispose();
    _message.dispose();
    super.dispose();
  }

  void _send() {
    if (!_form.currentState!.validate()) return;
    final subject = _subject.text.trim().isEmpty ? '$_topic: hello from ${_name.text.trim()}' : _subject.text.trim();
    final body = '${_message.text.trim()}\n\n— ${_name.text.trim()}';
    final uri = 'mailto:${repo.profile.email}?subject=${Uri.encodeComponent(subject)}&body=${Uri.encodeComponent(body)}';
    openUrl(uri);
  }

  InputDecoration _dec(String label) => InputDecoration(
        labelText: label,
        labelStyle: AppText.body(14, color: AppColors.inkMuted),
        filled: true,
        fillColor: AppColors.background,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.line)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.line)),
        focusedBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: const BorderSide(color: AppColors.primary, width: 1.6)),
      );

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(Bp.mobile(context) ? 22 : 36),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(30),
        border: Border.all(color: AppColors.line),
        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 40, offset: const Offset(0, 20))],
      ),
      child: Form(
        key: _form,
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Send a message', style: AppText.display(30, weight: FontWeight.w700)),
          const SizedBox(height: 6),
          Text('This opens your email app with everything filled in.', style: AppText.body(14)),
          const SizedBox(height: 24),
          Text('I’D LIKE TO TALK ABOUT', style: AppText.label(size: 11)),
          const SizedBox(height: 10),
          Wrap(spacing: 8, runSpacing: 8, children: [
            for (final t in _topics)
              GestureDetector(
                onTap: () => setState(() => _topic = t),
                child: MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 200),
                    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
                    decoration: BoxDecoration(
                      color: _topic == t ? AppColors.ink : AppColors.surfaceMuted,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Text(t, style: AppText.body(14, color: _topic == t ? Colors.white : AppColors.ink, weight: FontWeight.w600, height: 1.1)),
                  ),
                ),
              ),
          ]),
          const SizedBox(height: 22),
          TextFormField(
            controller: _name,
            decoration: _dec('Your name'),
            validator: (v) => (v == null || v.trim().isEmpty) ? 'Please add your name' : null,
          ),
          const SizedBox(height: 14),
          TextFormField(controller: _subject, decoration: _dec('Subject (optional)')),
          const SizedBox(height: 14),
          TextFormField(
            controller: _message,
            minLines: 5,
            maxLines: 8,
            decoration: _dec('Message'),
            validator: (v) => (v == null || v.trim().length < 10) ? 'A few more words, please' : null,
          ),
          const SizedBox(height: 24),
          MagneticButton(label: 'Open in email', icon: Icons.send_rounded, onTap: _send),
        ]),
      ),
    );
  }
}
