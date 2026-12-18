import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// One saved contract, exactly as the user built it: the filled text is kept
/// rather than the fields, so editing the template later cannot change what
/// was agreed.
class SavedContract {
  const SavedContract({
    required this.id,
    required this.templateId,
    required this.title,
    required this.body,
    required this.savedAt,
  });

  final String id;
  final String templateId;
  final String title;
  final String body;
  final DateTime savedAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'templateId': templateId,
        'title': title,
        'body': body,
        'savedAt': savedAt.toIso8601String(),
      };

  static SavedContract fromJson(Map<String, dynamic> json) => SavedContract(
        id: json['id'] as String? ?? '',
        templateId: json['templateId'] as String? ?? '',
        title: json['title'] as String? ?? '',
        body: json['body'] as String? ?? '',
        savedAt:
            DateTime.tryParse(json['savedAt'] as String? ?? '') ?? DateTime.now(),
      );
}

/// Everything the app keeps between launches, in one place. On this device
/// only: no account, no sync, nothing leaves the phone.
class Store {
  Store._(this._prefs);

  final SharedPreferences _prefs;

  static Future<Store> open() async {
    final store = Store._(await SharedPreferences.getInstance());
    store.rewardedUnlocks.value =
        (store._prefs.getStringList('rewardedUnlocks') ?? const <String>[])
            .toSet();
    return store;
  }

  String get locale => _prefs.getString('locale') ?? 'en';
  Future<void> setLocale(String code) => _prefs.setString('locale', code);

  bool get onboardingSeen => _prefs.getBool('onboarding') ?? false;
  Future<void> setOnboardingSeen() => _prefs.setBool('onboarding', true);

  bool get paywallShown => _prefs.getBool('paywall') ?? false;
  Future<void> setPaywallShown() => _prefs.setBool('paywall', true);

  /// Items opened one by one with a rewarded ad. Kept on this device and
  /// honoured even when billing or ads are unavailable, so a reward the
  /// user already earned never disappears.
  final ValueNotifier<Set<String>> rewardedUnlocks =
      ValueNotifier<Set<String>>(<String>{});

  bool isRewardedUnlocked(String id) => rewardedUnlocks.value.contains(id);

  Future<void> addRewardedUnlock(String id) async {
    final next = {...rewardedUnlocks.value, id};
    rewardedUnlocks.value = next;
    await _prefs.setStringList('rewardedUnlocks', next.toList());
  }

  bool get cachedPro => _prefs.getBool('pro') ?? false;
  Future<void> setCachedPro(bool value) => _prefs.setBool('pro', value);

  List<String> get favorites => _prefs.getStringList('favorites') ?? const <String>[];
  Future<void> toggleFavorite(String id) async {
    final list = [...favorites];
    if (!list.remove(id)) list.add(id);
    await _prefs.setStringList('favorites', list);
  }

  bool isFavorite(String id) => favorites.contains(id);

  /// The freelancer's own saved details (name, usual terms), used to
  /// pre-fill the contract form and letters. On this device only.
  Map<String, String> get profile {
    final raw = _prefs.getString('profile');
    if (raw == null || raw.isEmpty) return const {};
    try {
      final map = jsonDecode(raw) as Map<String, dynamic>;
      return {for (final e in map.entries) e.key: '${e.value}'};
    } catch (_) {
      return const {};
    }
  }

  Future<void> setProfile(Map<String, String> values) =>
      _prefs.setString('profile', jsonEncode(values));

  Future<void> clearProfile() => _prefs.remove('profile');

  Set<String> get checked => (_prefs.getStringList('checked') ?? const <String>[]).toSet();
  Future<void> toggleChecked(String id) async {
    final set = checked;
    if (!set.remove(id)) set.add(id);
    await _prefs.setStringList('checked', set.toList());
  }

  List<SavedContract> get saved {
    final raw = _prefs.getStringList('contracts') ?? const <String>[];
    final out = <SavedContract>[];
    for (final line in raw) {
      try {
        out.add(SavedContract.fromJson(jsonDecode(line) as Map<String, dynamic>));
      } catch (_) {
        // A row written by an older build that cannot be read is dropped
        // rather than taking the saved list down with it.
      }
    }
    out.sort((a, b) => b.savedAt.compareTo(a.savedAt));
    return out;
  }

  Future<void> addContract(SavedContract contract) async {
    final rows = [...(_prefs.getStringList('contracts') ?? const <String>[])];
    rows.add(jsonEncode(contract.toJson()));
    await _prefs.setStringList('contracts', rows);
  }

  /// Replaces one saved contract after the user edits it. Only that row
  /// changes; every other saved contract is untouched.
  Future<void> updateContract(SavedContract contract) async {
    final rows = [...(_prefs.getStringList('contracts') ?? const <String>[])];
    for (var i = 0; i < rows.length; i++) {
      try {
        final map = jsonDecode(rows[i]) as Map<String, dynamic>;
        if (map['id'] == contract.id) {
          rows[i] = jsonEncode(contract.toJson());
        }
      } catch (_) {
        // Unreadable rows are left alone here; the saved list drops them.
      }
    }
    await _prefs.setStringList('contracts', rows);
  }

  Future<void> removeContract(String id) async {
    final rows = [...(_prefs.getStringList('contracts') ?? const <String>[])];
    rows.removeWhere((line) {
      try {
        final map = jsonDecode(line) as Map<String, dynamic>;
        return map['id'] == id;
      } catch (_) {
        return true;
      }
    });
    await _prefs.setStringList('contracts', rows);
  }
}
