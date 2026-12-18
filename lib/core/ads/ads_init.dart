import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:google_mobile_ads/google_mobile_ads.dart';

import 'ad_config.dart';

/// How far the ads path got. The app shows an ad only in [ready].
enum AdsState { unconfigured, consentFailed, consentDenied, initFailed, ready }

/// Consent, then the ads SDK, awaited and handled. Never throws: an
/// unconfigured, refused or failing build runs with ads off.
class AdsInit {
  AdsInit._();

  static final ValueNotifier<bool> adsReady = ValueNotifier<bool>(false);
  static final Completer<void> _ready = Completer<void>();

  static AdsState state = AdsState.unconfigured;
  static String? error;

  static Future<void> whenReady() =>
      adsReady.value ? Future<void>.value() : _ready.future;

  static const String logTag = 'AdsInit';
  static String get logLine =>
      error == null ? '$logTag: ${state.name}' : '$logTag: ${state.name} $error';

  /// True when the user must be offered a way to change the consent
  /// choice (EEA/UK). The settings page shows its privacy-options row
  /// only then.
  static Future<bool> privacyOptionsRequired() async {
    if (!AdConfig.isConfigured) return false;
    try {
      final status = await ConsentInformation.instance
          .getPrivacyOptionsRequirementStatus();
      return status == PrivacyOptionsRequirementStatus.required;
    } catch (_) {
      return false;
    }
  }

  /// Reopens the consent form so the choice can be changed.
  static Future<void> showPrivacyOptions() async {
    try {
      await ConsentForm.showPrivacyOptionsForm((FormError? e) {
        if (e != null) debugPrint('$logTag: privacy options ${e.message}');
      });
    } catch (e) {
      debugPrint('$logTag: privacy options failed $e');
    }
  }

  static Future<AdsState> start() async {
    adsReady.value = false;
    error = null;
    if (kIsWeb || !AdConfig.isConfigured) {
      state = AdsState.unconfigured;
      debugPrint(logLine);
      return state;
    }
    try {
      final consent = Completer<void>();
      ConsentInformation.instance.requestConsentInfoUpdate(
        ConsentRequestParameters(),
        () {
          if (!consent.isCompleted) consent.complete();
        },
        (FormError e) {
          error = e.message;
          if (!consent.isCompleted) consent.complete();
        },
      );
      await consent.future;
      if (await ConsentInformation.instance.isConsentFormAvailable()) {
        await ConsentForm.loadAndShowConsentFormIfRequired((FormError? e) {
          if (e != null) error = e.message;
        });
      }
      if (!await ConsentInformation.instance.canRequestAds()) {
        state = AdsState.consentDenied;
        debugPrint(logLine);
        return state;
      }
      // iOS: ask for tracking permission after consent, before the ads
      // SDK starts, so the first ad request already knows the answer.
      // Declining still allows ads; they are simply less personal.
      if (AdConfig.isIos) {
        try {
          await Future<void>.delayed(const Duration(milliseconds: 1200));
          await const MethodChannel('roidnet/att')
              .invokeMethod<String>('requestTracking');
        } catch (e) {
          debugPrint('$logTag: ATT request failed $e');
        }
      }
      await MobileAds.instance.updateRequestConfiguration(
        RequestConfiguration(
          tagForChildDirectedTreatment:
              TagForChildDirectedTreatment.unspecified,
          maxAdContentRating: MaxAdContentRating.pg,
        ),
      );
      await MobileAds.instance.initialize();
      state = AdsState.ready;
      adsReady.value = true;
      if (!_ready.isCompleted) _ready.complete();
      debugPrint(logLine);
      return state;
    } catch (e) {
      error = '$e';
      state = AdsState.initFailed;
      adsReady.value = false;
      debugPrint(logLine);
      return state;
    }
  }
}
