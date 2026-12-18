// Renders this app's own screens at phone size so the store art is built from
// the real UI, not from a mock.
//   STORE_FRAMES=1 FRAME_LANG=en flutter test test/store_frames_test.dart
// Writes store/frames/<lang>/NN-name.png at 1320x2868.
import 'dart:io';
import 'dart:ui' as ui;

import 'package:flutter/rendering.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:freelancecontracts/content/templates.dart';
import 'package:freelancecontracts/core/store.dart';
import 'package:freelancecontracts/core/strings.dart';
import 'package:freelancecontracts/features/builder_page.dart';
import 'package:freelancecontracts/features/checklist_page.dart';
import 'package:freelancecontracts/features/clauses_tab.dart';
import 'package:freelancecontracts/features/contracts_tab.dart';
import 'package:freelancecontracts/features/letters_tab.dart';
import 'package:purchases_flutter/purchases_flutter.dart' hide Store;
import 'package:freelancecontracts/core/billing.dart';
import 'package:freelancecontracts/core/iap_config.dart';
import 'package:freelancecontracts/features/paywall_page.dart';
import 'package:freelancecontracts/features/template_page.dart';
import 'package:freelancecontracts/features/tools_page.dart';
import 'package:freelancecontracts/main.dart';
import 'package:freelancecontracts/content/clauses.dart';
import 'package:freelancecontracts/content/letters.dart';
import 'package:freelancecontracts/features/clause_flow.dart';
import 'package:freelancecontracts/features/clause_picker_page.dart';
import 'package:freelancecontracts/features/preview_page.dart';
import 'package:freelancecontracts/contract_engine.dart';

Future<void> _fonts() async {
  final root = Platform.environment['FLUTTER_ROOT'];
  if (root == null) {
    fail('FLUTTER_ROOT is not set; without it every icon is a box');
  }
  for (final (family, path) in [
    ('Almarai', 'assets/fonts/Almarai-Regular.ttf'),
    ('Almarai', 'assets/fonts/Almarai-Bold.ttf'),
    ('Almarai', 'assets/fonts/Almarai-ExtraBold.ttf'),
    ('DMSerif', 'assets/fonts/DMSerifDisplay-Regular.ttf'),
    ('Amiri', 'assets/fonts/Amiri-Bold.ttf'),
    (
      'MaterialIcons',
      '$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf',
    ),
  ]) {
    final loader = FontLoader(family)
      ..addFont(
        Future.value(ByteData.sublistView(File(path).readAsBytesSync())),
      );
    await loader.load();
  }
}

Future<void> _write(
  WidgetTester tester,
  GlobalKey key,
  String lang,
  String name,
) async {
  await tester.runAsync(() async {
    final boundary =
        key.currentContext!.findRenderObject()! as RenderRepaintBoundary;
    final image = await boundary.toImage(pixelRatio: 3);
    final data = (await image.toByteData(format: ui.ImageByteFormat.png))!;
    final dir = Directory('store/frames/$lang')..createSync(recursive: true);
    final bytes = data.buffer.asUint8List();
    File('${dir.path}/$name.png').writeAsBytesSync(bytes);
    image.dispose();
    // ignore: avoid_print
    print('wrote store/frames/$lang/$name.png (${bytes.length} bytes)');
  });
}

/// A package shaped exactly like the one RevenueCat hands the app.
Package _framePackage(String identifier, String price) => Package.fromJson({
  'identifier': r'$rc_lifetime',
  'packageType': 'LIFETIME',
  'product': {
    'identifier': identifier,
    'description': 'Every guide and the log',
    'title': 'Pro Lifetime',
    'price': 49.99,
    'priceString': price,
    'currencyCode': 'USD',
    'productCategory': 'NON_SUBSCRIPTION',
  },
  'presentedOfferingContext': {'offeringIdentifier': 'default'},
});


/// A plausible value for every placeholder the wording uses, in both
/// languages, so a captured contract reads like one somebody filled in
/// rather than a form with brackets in it.
String _sample(String key, String lang) {
  const en = <String, String>{
    'client': 'Northwind Studio',
    'deposit': 'A deposit of 50% is due before work starts.',
    'fee': '2,400 USD',
    'freelancer': 'Sara Haddad',
    'jurisdiction': 'the courts of Dubai, UAE',
    'notes': 'Either party may end this agreement with 14 days written notice.',
    'project': 'Brand refresh',
    'revisions': 'two rounds of revisions',
    'scope': 'Logo, colour system and a one-page usage guide',
    'start': '12 January 2027',
    'terms': 'within 14 days of the invoice date',
  };
  const ar = <String, String>{
    'client': 'استوديو نورث ويند',
    'deposit': 'دفعة مقدمة 50% قبل بدء العمل.',
    'fee': '2,400 دولار',
    'freelancer': 'سارة حداد',
    'jurisdiction': 'محاكم دبي، الإمارات',
    'notes': 'يحق لأي طرف إنهاء الاتفاق بإشعار خطي قبل 14 يوماً.',
    'project': 'تجديد الهوية',
    'revisions': 'جولتا تعديل',
    'scope': 'شعار ونظام ألوان ودليل استخدام من صفحة واحدة',
    'start': '12 يناير 2027',
    'terms': 'خلال 14 يوماً من تاريخ الفاتورة',
  };
  final values = lang == 'ar' ? ar : en;
  return values[key] ?? (lang == 'ar' ? 'حسب الاتفاق' : 'as agreed');
}

void main() {
  testWidgets('store frames', (tester) async {
    if (Platform.environment['STORE_FRAMES'] != '1') {
      markTestSkipped('needs STORE_FRAMES=1; the frames are taken locally');
      return;
    }
    final lang = Platform.environment['FRAME_LANG'] ?? 'en';
    appLocale.value = lang;
    SharedPreferences.setMockInitialValues({
      'locale': lang,
      'onboarding': true,
      'paywall': true,
      'checked': ['k1', 'k2', 'k3', 'k4', 'k5', 'k6', 'k7', 'k8', 'k9'],
    });
    await _fonts();
    tester.view.physicalSize = const Size(1320, 2868);
    tester.view.devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    final store = await Store.open();
    final template = templates.first;
    final key = GlobalKey();

    Future<void> shot(String name, Widget page, {int taps = 0}) async {
      await tester.pumpWidget(
        ContractKitApp(
          store: store,
          home: RepaintBoundary(
            key: key,
            // A real phone leaves room for the status bar and the home
            // indicator; the frame is drawn inside that, not edge to edge.
            child: MediaQuery(
              data: const MediaQueryData(
                size: Size(440, 956),
                padding: EdgeInsets.only(top: 54, bottom: 30),
                viewPadding: EdgeInsets.only(top: 54, bottom: 30),
              ),
              child: page,
            ),
          ),
        ),
      );
      for (var i = 0; i < 6; i++) {
        await tester.pump(const Duration(milliseconds: 220));
      }
      for (var t = 0; t < taps; t++) {
        await tester.tap(find.byType(FilledButton).last);
        for (var i = 0; i < 4; i++) {
          await tester.pump(const Duration(milliseconds: 220));
        }
      }
      await _write(tester, key, lang, name);
    }

    await shot('01-contracts', ContractsTab(store: store));
    await shot(
      '02-template',
      TemplatePage(template: template, store: store, locked: false),
    );
    await shot('03-builder', BuilderPage(template: template, store: store));
    await tester.enterText(find.byType(TextField).at(0), 'Sara Haddad');
    await tester.enterText(find.byType(TextField).at(1), 'Northwind Studio');
    await tester.enterText(find.byType(TextField).at(2), 'Brand refresh');
    await tester.enterText(
      find.byType(TextField).at(3),
      'Logo, colour system and a one-page usage guide',
    );
    await tester.pump(const Duration(milliseconds: 200));
    await _write(tester, key, lang, '04-builder-filled');
    await shot('05-clauses', ClausesTab(store: store));
    await shot('06-letters', LettersTab(store: store));
    await shot('07-checklist', ChecklistPage(store: store));
    await shot('08-tools', const ToolsPage());
    await shot(
      '09-calculator',
      const CalculatorPage(kind: ToolKind.lateFee, title: 'Late fee'),
    );
    // The frame that sells the app must not show the dead-paywall branch: with
    // no packages the paywall says purchases are unavailable, and a buyer reads
    // that as an app that cannot take their money. Seed it the way the paywall
    // render test does, with the identifiers and prices RevenueCat serves.
    Billing.debugPackages = [
      _framePackage(IapConfig.yearly, r'$19.99'),
      _framePackage(IapConfig.lifetime, r'$49.99'),
    ];
    await shot('10-pro', PaywallPage(store: store));
    Billing.debugPackages = null;
    await shot(
      '11-letter',
      LetterPage(letter: letters.first, store: store, locked: false),
    );
    await shot(
      '02-flow',
      SizedBox(
        width: 440,
        height: 956,
        child: ClauseFlow(clause: clauses.first, store: store),
      ),
    );
    // 12 the finished contract, with the PDF export the buyer takes away.
    final previewValues = <String, String>{
      for (final key in template.placeholders) key: _sample(key, lang),
    };
    await shot(
      '12-preview',
      PreviewPage(
        template: template,
        body: fillContract(template.body(lang == 'ar'), previewValues),
        store: store,
      ),
    );
    // 13 adding clauses into the contract being built.
    await shot(
      '13-clause-picker',
      ClausePickerPage(
        store: store,
        selected: {clauses[0].id, clauses[2].id, clauses[4].id},
      ),
    );
    await shot(
      '03-flow-wording',
      SizedBox(
        width: 440,
        height: 956,
        child: ClauseFlow(clause: clauses.first, store: store),
      ),
      taps: 3,
    );
  });
}
