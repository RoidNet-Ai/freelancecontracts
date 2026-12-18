import 'package:material_ui/material_ui.dart';

import '../core/ads/app_open_ad.dart';
import '../core/ads/banner_ad_bar.dart';
import '../core/store.dart';
import '../core/strings.dart';
import 'clauses_tab.dart';
import 'contracts_tab.dart';
import 'letters_tab.dart';
import 'settings_tab.dart';

class Shell extends StatefulWidget {
  const Shell({super.key, required this.store});

  final Store store;

  @override
  State<Shell> createState() => _ShellState();
}

class _ShellState extends State<Shell> with WidgetsBindingObserver {
  int _index = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.paused) {
      AppOpenAds.onBackground();
    } else if (state == AppLifecycleState.resumed) {
      AppOpenAds.onForeground();
    }
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String>(
      valueListenable: appLocale,
      builder: (context, _, _) {
        final pages = [
          ContractsTab(store: widget.store),
          ClausesTab(store: widget.store),
          LettersTab(store: widget.store),
          SettingsTab(store: widget.store),
        ];
        return Scaffold(
          body: IndexedStack(index: _index, children: pages),
          // The banner sits fully above the slim bottom bar and
          // collapses to nothing while loading, on no-fill, or for Pro:
          // no empty frame is ever reserved.
          bottomNavigationBar: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const BannerAdBar(),
              NavigationBar(
                height: 60,
                selectedIndex: _index,
                onDestinationSelected: (i) => setState(() => _index = i),
                destinations: [
                  NavigationDestination(
                    icon: const Icon(Icons.description_outlined),
                    selectedIcon: const Icon(Icons.description),
                    label: s['homeTemplates'],
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.rule_folder_outlined),
                    selectedIcon: const Icon(Icons.rule_folder),
                    label: s['homeClauses'],
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.mail_outline),
                    selectedIcon: const Icon(Icons.mail),
                    label: s['homeLetters'],
                  ),
                  NavigationDestination(
                    icon: const Icon(Icons.tune),
                    selectedIcon: const Icon(Icons.tune),
                    label: s['settings'],
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
