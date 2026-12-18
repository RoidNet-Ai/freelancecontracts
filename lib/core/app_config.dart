import 'package:material_ui/material_ui.dart';

/// Central app configuration (RoidNet standard): identity, links, contact.
class AppConfig {
  AppConfig._();

  static const String appNameEn = 'Freelance Contract Kit';
  static const String appNameAr = 'عقود العمل الحر';

  static const String packageName = 'com.roidnet.freelancecontracts';
  static String get packageSuffix =>
      packageName.replaceFirst('com.roidnet.', '');

  /// Ink and paper: a document app, not a dashboard. This app's own identity.
  static const Color seed = Color(0xFF1B2A4A);
  static const Color accent = Color(0xFFC87941);
  static const Color paper = Color(0xFFFBF7F0);

  static const String defaultLocale = 'en';

  static String get privacyPolicyUrl =>
      'https://roidnet.com/links/app-privacy.html?utm_source=$packageSuffix';
  static String get termsOfUseUrl =>
      'https://roidnet.com/links/app-terms.html?utm_source=$packageSuffix';
  static String get ourAppsUrl =>
      'https://roidnet.com/links/apps.html?utm_source=$packageSuffix';
  static String get whatsappChannelUrl =>
      'https://roidnet.com/l/wa-channel/?utm_source=$packageSuffix';
  static const String roidnetUrl = 'https://roidnet.com/';
  static const String supportEmail = 'info@roidnet.com';
  static const String developerName = 'RoidNet';
  static const String whatsappNumber = '+963933025098';

  static String getWhatsappUrl(String languageCode) {
    final isArabic = languageCode == 'ar';
    final appName = isArabic ? appNameAr : appNameEn;
    // Arabic UI: development-services message. English/US UI: app
    // support only, never selling development services (2026-12-18).
    final message = isArabic
        ? 'السلام عليكم، أنا قادم من تطبيق ($appName) وأرغب في الاستفسار عن خدمات تطوير التطبيقات مخصصة.'
        : 'Hello, I need help with the $appName app.';
    return 'https://wa.me/${whatsappNumber.replaceAll('+', '').replaceAll(' ', '')}'
        '?text=${Uri.encodeComponent(message)}';
  }

  static String get playStoreUrl =>
      'https://play.google.com/store/apps/details?id=$packageName';
  static const String playSubscriptionsUrl =
      'https://play.google.com/store/account/subscriptions';
  static const String appStoreSubscriptionsUrl =
      'https://apps.apple.com/account/subscriptions';
}
