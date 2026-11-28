import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:oneup/core/router/app_router.dart';
import 'package:oneup/core/services/haptics.dart';
import 'package:oneup/core/services/secure_store.dart';
import 'package:oneup/features/market/market_flags.dart';
import 'package:oneup/main.dart';
import 'mem_store.dart';

/// v1 ships with Market as "coming soon": the tab shows a placeholder and no deep link may reach
/// the demo cart, checkout or orders.
void main() {
  setUp(() => Haptics.enabled = false);

  test('Market is off for v1', () => expect(kMarketLive, isFalse));

  testWidgets('market tab and every /market/... deep link land on the coming-soon page', (t) async {
    t.view.physicalSize = const Size(1236, 2745);
    t.view.devicePixelRatio = 3;
    addTearDown(t.view.reset);
    final store = MemStore()
      ..m[SecureStore.kOnboarded] = 'true'
      ..m['welcome_shown_v1'] = 'x'
      ..m['ritual_settings_v1'] = '{"popup":false}';
    final container = ProviderContainer(overrides: [secureStoreProvider.overrideWithValue(store)]);
    addTearDown(container.dispose);
    await t.pumpWidget(UncontrolledProviderScope(container: container, child: const OneUpApp()));
    await t.pump(const Duration(seconds: 3));
    final router = container.read(routerProvider);

    for (final path in [
      '/market',
      '/market/cart',
      '/market/checkout',
      '/market/orders',
      '/market/wishlist',
      '/market/p/ph-yoga-mat',
      '/market/p/ph-medicine',
      '/market/c/Yoga',
    ]) {
      router.go(path);
      await t.pump(const Duration(milliseconds: 600));
      await t.pump(const Duration(milliseconds: 600));
      expect(router.routeInformationProvider.value.uri.path, '/market', reason: '$path should redirect to /market');
      expect(find.byKey(const Key('market-coming-soon')), findsOneWidget, reason: '$path should show coming soon');
      expect(find.byKey(const Key('market-search')), findsNothing, reason: 'no catalogue search');
      expect(find.textContaining('Checkout'), findsNothing);
      expect(find.textContaining('SAMPLE'), findsNothing);
    }
    t.takeException();
  });
}
