import 'dart:async';

import 'package:sentry_flutter/sentry_flutter.dart';

import '../config/env.dart';

/// Optional crash reporting. Off unless a `SENTRY_DSN` is supplied at build time, exactly like
/// Supabase: a bare `flutter run` sends nothing anywhere.
///
/// Privacy: reports carry stack traces and device/OS info only. No user identity, no screenshots,
/// no view hierarchy, no breadcrumbs (taps and navigation could reveal wellness activity), no
/// performance traces. Disclose it in the privacy policy and the store privacy answers before
/// turning it on [VERIFY with the lawyer].
class CrashReporting {
  const CrashReporting._();

  static bool get enabled => Env.sentryDsn.isNotEmpty;

  /// Runs [appRunner] under crash reporting when enabled, otherwise just runs it.
  static Future<void> run(FutureOr<void> Function() appRunner) async {
    if (!enabled) return appRunner();
    await SentryFlutter.init(configure, appRunner: appRunner);
  }

  static void configure(SentryFlutterOptions o) {
    o.dsn = Env.sentryDsn;
    o.environment = Env.sentryEnvironment;
    o.sendDefaultPii = false;
    o.attachScreenshot = false;
    o.attachViewHierarchy = false;
    o.enableUserInteractionBreadcrumbs = false;
    o.enableAutoNativeBreadcrumbs = false;
    o.tracesSampleRate = 0;
    o.beforeBreadcrumb = (breadcrumb, hint) => null;
    o.beforeSend = scrub;
  }

  /// Removes anything that could identify a person from an outgoing event.
  /// (`SentryEvent.copyWith` ignores null, so the fields are overwritten with empty values.)
  static SentryEvent? scrub(SentryEvent event, Hint hint) =>
      event.copyWith(user: SentryUser(id: 'anonymous'), request: SentryRequest(), breadcrumbs: const <Breadcrumb>[]);
}
