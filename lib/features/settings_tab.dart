import 'package:material_ui/material_ui.dart';
import 'package:in_app_review/in_app_review.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'package:share_plus/share_plus.dart';
import 'package:url_launcher/url_launcher.dart';

import 'package:flutter/foundation.dart';

import '../core/ads/ads_init.dart';
import '../core/app_config.dart';
import '../core/billing.dart';
import '../core/store.dart';
import '../core/strings.dart';
import '../widgets.dart';
import '../widgets/art.dart';
import 'onboarding_page.dart';
import 'profile_page.dart';
import 'paywall_page.dart';

class SettingsTab extends StatefulWidget {
  const SettingsTab({super.key, required this.store});

  final Store store;

  @override
  State<SettingsTab> createState() => _SettingsTabState();
}

class _SettingsTabState extends State<SettingsTab> {
  String _version = '';
  bool _privacyOptions = false;

  @override
  void initState() {
    super.initState();
    AdsInit.privacyOptionsRequired().then((required) {
      if (mounted) setState(() => _privacyOptions = required);
    });
    PackageInfo.fromPlatform().then((info) {
      if (!mounted) return;
      setState(() => _version = '${info.version} (${info.buildNumber})');
    });
  }

  Future<void> _open(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      if (!mounted) return;
      toast(context, s['openFailed']);
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 28),
          children: [
            Text(
              s.appName,
              style: theme.textTheme.headlineSmall?.copyWith(
                color: AppConfig.seed,
              ),
            ),
            const SizedBox(height: 2),
            Text(
              s['settings'],
              style: theme.textTheme.bodySmall?.copyWith(
                color: const Color(0xFF6B6255),
              ),
            ),
            const SizedBox(height: 14),
            const SceneArt(Scene.settings, height: 132),
            SectionTitle(s['settingsGeneral']),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.language),
                    title: Text(s['language']),
                    subtitle: Text(
                      s.isAr ? s['arabic'] : s['english'],
                      style: theme.textTheme.bodySmall,
                    ),
                    trailing: Switch(
                      value: s.isAr,
                      onChanged: (value) async {
                        final code = value ? 'ar' : 'en';
                        appLocale.value = code;
                        await widget.store.setLocale(code);
                      },
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.person_outline),
                    title: Text(s['myProfile']),
                    trailing: const Icon(Icons.chevron_right, size: 20),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => ProfilePage(store: widget.store),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ValueListenableBuilder<bool>(
                    valueListenable: Billing.isPro,
                    builder: (context, pro, _) => ListTile(
                      leading: const Icon(Icons.workspace_premium_outlined),
                      title: Text(pro ? s['pro'] : s['settingsRemoveAds']),
                      trailing: const Icon(Icons.chevron_right, size: 20),
                      onTap: () => showPaywall(context, widget.store),
                    ),
                  ),
                ],
              ),
            ),
            SectionTitle(s['settingsAbout']),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.star_outline),
                    title: Text(s['settingsRate']),
                    onTap: () async {
                      final review = InAppReview.instance;
                      if (await review.isAvailable()) {
                        await review.requestReview();
                      } else if (defaultTargetPlatform !=
                          TargetPlatform.iOS) {
                        await _open(AppConfig.playStoreUrl);
                      }
                    },
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.share_outlined),
                    title: Text(s['settingsShare']),
                    onTap: () => SharePlus.instance.share(
                      ShareParams(
                        text:
                            '${s.appName}: ${s.tagline} ${AppConfig.playStoreUrl}',
                        sharePositionOrigin: shareOrigin(context),
                      ),
                    ),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.apps),
                    title: Text(s['settingsOurApps']),
                    onTap: () => _open(AppConfig.ourAppsUrl),
                  ),
                  const Divider(height: 1),
                  // Contact follows the UI language: Arabic leads with
                  // WhatsApp; English leads with support email and keeps
                  // WhatsApp secondary below it.
                  if (s.isAr) ...[
                    ListTile(
                      leading: const Icon(Icons.chat_bubble_outline),
                      title: Text(s['settingsWhatsapp']),
                      onTap: () =>
                          _open(AppConfig.getWhatsappUrl(s.locale)),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.mail_outline),
                      title: Text(s['settingsSupportEmail']),
                      subtitle: Text(AppConfig.supportEmail),
                      onTap: () => _open('mailto:${AppConfig.supportEmail}'),
                    ),
                  ] else ...[
                    ListTile(
                      leading: const Icon(Icons.mail_outline),
                      title: Text(s['settingsSupportEmail']),
                      subtitle: Text(AppConfig.supportEmail),
                      onTap: () => _open('mailto:${AppConfig.supportEmail}'),
                    ),
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.chat_bubble_outline),
                      title: Text(s['settingsWhatsapp']),
                      onTap: () =>
                          _open(AppConfig.getWhatsappUrl(s.locale)),
                    ),
                  ],
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.help_outline),
                    title: Text(s['howItWorks']),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (context) => OnboardingPage(
                          onDone: () => Navigator.of(context).pop(),
                        ),
                      ),
                    ),
                  ),
                  if (_privacyOptions) ...[
                    const Divider(height: 1),
                    ListTile(
                      leading: const Icon(Icons.privacy_tip_outlined),
                      title: Text(s['privacyOptions']),
                      onTap: AdsInit.showPrivacyOptions,
                    ),
                  ],
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.business_outlined),
                    title: Text(s['aboutDeveloper']),
                    subtitle: const Text('roidnet.com'),
                    onTap: () => _open(AppConfig.roidnetUrl),
                  ),
                ],
              ),
            ),
            SectionTitle(s['legalNote']),
            Card(
              child: Column(
                children: [
                  ListTile(
                    leading: const Icon(Icons.privacy_tip_outlined),
                    title: Text(s['settingsPrivacy']),
                    onTap: () => _open(AppConfig.privacyPolicyUrl),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.description_outlined),
                    title: Text(s['settingsTerms']),
                    onTap: () => _open(AppConfig.termsOfUseUrl),
                  ),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(Icons.info_outline),
                    title: Text(s['settingsVersion']),
                    subtitle: Text(_version),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            NoteBox(s.disclaimerText),
          ],
        ),
      ),
    );
  }
}
