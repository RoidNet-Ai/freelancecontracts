import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:freelancecontracts/core/app_config.dart';

/// The owner's standing rules, checked in CI so they cannot regress:
/// Latin digits only, one Syrian WhatsApp button with the approved
/// message and no number shown as text, native ads in a real MediaView,
/// a slim bottom bar with the banner above it, manual iOS signing, and
/// no secrets in the public repo.
void main() {
  final libFiles = Directory('lib')
      .listSync(recursive: true)
      .whereType<File>()
      .where((f) => f.path.endsWith('.dart'))
      .toList();
  String read(String path) => File(path).readAsStringSync();

  test('no Arabic-Indic digits anywhere in lib', () {
    final digits = RegExp(r'[\u0660-\u0669\u06F0-\u06F9]');
    for (final file in libFiles) {
      expect(digits.hasMatch(file.readAsStringSync()), isFalse,
          reason: file.path);
    }
  });

  test('no Turkish number and the Syrian number lives only in AppConfig', () {
    for (final file in libFiles) {
      final text = file.readAsStringSync();
      expect(text.contains('+90'), isFalse, reason: file.path);
      if (!file.path.endsWith('app_config.dart')) {
        expect(text.contains('933025098'), isFalse, reason: file.path);
      }
    }
    expect(AppConfig.whatsappNumber, startsWith('+963'));
  });

  test('the WhatsApp message is the approved development text', () {
    final ar = Uri.decodeComponent(AppConfig.getWhatsappUrl('ar'));
    expect(
      ar,
      contains('أنا قادم من تطبيق (عقود العمل الحر) وأرغب في الاستفسار '
          'عن خدمات تطوير التطبيقات مخصصة.'),
    );
    // English/US UI: support message only, never selling development.
    final en = Uri.decodeComponent(AppConfig.getWhatsappUrl('en'));
    expect(en, contains('I need help with the Freelance Contract Kit app.'));
    expect(en.contains('development services'), isFalse);
  });

  test('native ads render the main asset in a real MediaView', () {
    final android = read(
        'android/app/src/main/kotlin/com/roidnet/freelancecontracts/ListTileNativeAdFactory.kt');
    expect(android, contains('MediaView'));
    expect(android, contains('mediaContent'));
    final layout = read('android/app/src/main/res/layout/native_ad_list_tile.xml');
    expect(layout, contains('com.google.android.gms.ads.nativead.MediaView'));
    final ios = read('ios/Runner/AppDelegate.swift');
    expect(ios, contains('MediaView()'));
    expect(ios, contains('mediaContent'));
  });

  test('slim bottom bar, banner above it, collapsing when unfilled', () {
    final shell = read('lib/features/shell.dart');
    expect(shell, contains('height: 60'));
    expect(shell.indexOf('const BannerAdBar()'),
        lessThan(shell.indexOf('NavigationBar(')));
    final banner = read('lib/core/ads/banner_ad_bar.dart');
    expect(banner, contains('SizedBox.shrink()'));
  });

  test('all five ad formats are wired and Pro removes them', () {
    for (final path in [
      'lib/core/ads/banner_ad_bar.dart',
      'lib/core/ads/interstitial.dart',
      'lib/core/ads/app_open_ad.dart',
      'lib/core/ads/native_ad_tile.dart',
      'lib/core/ads/rewarded.dart',
    ]) {
      expect(File(path).existsSync(), isTrue, reason: path);
      expect(read(path), contains('Billing.isPro'), reason: path);
    }
  });

  test('iOS manual signing pinned, PrivacyInfo present, no auto signing', () {
    final pbx = read('ios/Runner.xcodeproj/project.pbxproj');
    expect(pbx, contains('CODE_SIGN_STYLE = Manual;'));
    expect(pbx, contains('PrivacyInfo.xcprivacy in Resources'));
    expect(File('ios/Runner/PrivacyInfo.xcprivacy').existsSync(), isTrue);
    final workflow = read('.github/workflows/ios-build.yml');
    expect(workflow, contains('ZJCMV85R8V'));
    expect(workflow, isNot(contains('allowProvisioningUpdates')));
  });

  test('no secret-shaped values in lib', () {
    final secret = RegExp(
        r'(ghp_[A-Za-z0-9]{20,}|github_pat_|sk-[A-Za-z0-9]{20,}|BEGIN (RSA |EC )?PRIVATE KEY)');
    for (final file in libFiles) {
      expect(secret.hasMatch(file.readAsStringSync()), isFalse,
          reason: file.path);
    }
  });
}
