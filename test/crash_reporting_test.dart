import 'package:flutter_test/flutter_test.dart';
import 'package:oneup/core/services/crash_reporting.dart';
import 'package:sentry_flutter/sentry_flutter.dart';

void main() {
  test('crash reporting is off without a DSN', () => expect(CrashReporting.enabled, isFalse));

  test('scrub strips user, request and breadcrumbs from an event', () {
    final event = SentryEvent(
      user: SentryUser(id: 'u1', email: 'a@b.c', ipAddress: '1.2.3.4'),
      request: SentryRequest(url: 'https://x.test/path', data: const {'k': 'v'}),
      breadcrumbs: [Breadcrumb(message: 'tapped Emotional check-in')],
    );
    final out = CrashReporting.scrub(event, Hint())!;
    expect(out.user?.id, 'anonymous');
    expect(out.user?.email, isNull);
    expect(out.user?.ipAddress, isNull);
    expect(out.request?.url, isNull);
    expect(out.request?.data, isNull);
    expect(out.breadcrumbs, isEmpty);
  });

  test('configure applies the privacy settings', () {
    final o = SentryFlutterOptions();
    CrashReporting.configure(o);
    expect(o.sendDefaultPii, isFalse);
    expect(o.attachScreenshot, isFalse);
    expect(o.attachViewHierarchy, isFalse);
    expect(o.tracesSampleRate, 0);
    expect(o.beforeBreadcrumb!(Breadcrumb(message: 'x'), Hint()), isNull);
  });
}
