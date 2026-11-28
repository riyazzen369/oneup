import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/services/haptics.dart';
import '../../core/theme/app_colors.dart';
import '../../core/widgets/fx.dart';

/// Shown in place of the Market while [kMarketLive] is false.
class MarketComingSoonPage extends StatelessWidget {
  const MarketComingSoonPage({super.key});

  @override
  Widget build(BuildContext context) {
    final t = Theme.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: MeshBackground(
        child: SafeArea(
          bottom: false,
          child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
              children: [
                Text('Market',
                    style: t.textTheme.headlineMedium
                        ?.copyWith(fontWeight: FontWeight.w800)),
                const SizedBox(height: 16),
                GlassCard(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Icon(Icons.storefront_rounded,
                            size: 36, color: AppColors.secondary),
                        const SizedBox(height: 12),
                        Text('Coming soon',
                            key: const Key('market-coming-soon'),
                            style: t.textTheme.titleLarge
                                ?.copyWith(fontWeight: FontWeight.w700)),
                        const SizedBox(height: 8),
                        Text(
                          'We are putting together a small, carefully chosen shop for the eight areas of wellbeing. '
                          'Nothing is for sale yet.',
                          style: t.textTheme.bodyMedium,
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'Medicines and supplements will never be sold directly. They will stay consult-first, '
                          'with a qualified professional.',
                          style: t.textTheme.bodySmall,
                        ),
                      ]),
                ),
                const SizedBox(height: 12),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.groups_rounded),
                    title: const Text('Talk to an expert'),
                    subtitle: const Text('Book a session with a professional'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: Haptics.tap(() => context.go('/consult')),
                  ),
                ),
                Card(
                  child: ListTile(
                    leading: const Icon(Icons.menu_book_rounded),
                    title: const Text('Learn something new'),
                    subtitle: const Text('Short lessons for each dimension'),
                    trailing: const Icon(Icons.chevron_right_rounded),
                    onTap: Haptics.tap(() => context.go('/learn')),
                  ),
                ),
              ]),
        ),
      ),
    );
  }
}
