import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import '../../core/config/theme/app_theme.dart';
import '../../widgets/common.dart';
import '../../widgets/motion.dart';
import '../../widgets/site_scaffold.dart';

class NotFoundPage extends StatelessWidget {
  const NotFoundPage({super.key});

  @override
  Widget build(BuildContext context) {
    final mobile = Bp.mobile(context);
    return SiteScaffold(active: '', footer: false, children: [
      SizedBox(
        height: MediaQuery.sizeOf(context).height - 150,
        child: Center(
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Floating(
              amplitude: 14,
              child: Text('404', style: AppText.serif(mobile ? 140 : 240)),
            ).animate().fadeIn(duration: 600.ms).scale(begin: const Offset(0.8, 0.8), curve: Curves.easeOutBack),
            Text('This page wandered off.', style: AppText.display(mobile ? 28 : 44)),
            const SizedBox(height: 12),
            Text('Maybe it went for coffee. Let’s head back.', style: AppText.body(17)),
            const SizedBox(height: 30),
            MagneticButton(label: 'Take me home', onTap: () => go('/')),
          ]),
        ),
      ),
    ]);
  }
}
