import 'dart:async';

import 'package:firebase_analytics/firebase_analytics.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

class AppAnalytics {
  static FirebaseAnalytics? _analytics;
  static FirebaseAnalyticsObserver? _observer;

  static List<NavigatorObserver> get navigatorObservers {
    final observer = _observer;
    return observer == null ? const [] : [observer];
  }

  static void initialize() {
    final supported =
        kIsWeb ||
        defaultTargetPlatform == TargetPlatform.android;
    if (!supported) return;

    final analytics = FirebaseAnalytics.instance;
    _analytics = analytics;
    _observer = FirebaseAnalyticsObserver(analytics: analytics);
  }

  static void screenView(String name) {
    final analytics = _analytics;
    if (analytics == null) return;
    unawaited(_logScreenView(analytics, name));
  }

  static Future<void> _logScreenView(
    FirebaseAnalytics analytics,
    String name,
  ) async {
    try {
      await analytics.logScreenView(
        screenName: name,
        screenClass: 'MainScreen',
      );
    } catch (error, stackTrace) {
      debugPrint('Could not log screen view: $error\n$stackTrace');
    }
  }
}
