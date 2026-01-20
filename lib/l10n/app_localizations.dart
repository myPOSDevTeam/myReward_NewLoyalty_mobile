import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// AppLocalizations handles loading JSON-based translations
class AppLocalizations {
  final Locale locale;

  AppLocalizations(this.locale);

  /// Access the instance using AppLocalizations.of(context)
  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  /// Delegate for Flutter localization system
  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// Map containing key-value pairs from JSON
  late Map<String, dynamic> _localizedData;

  /// Load JSON file from assets
  Future<void> load() async {
    try {
      final jsonString =
          await rootBundle.loadString('assets/l10n/${locale.languageCode}.json');
      _localizedData = json.decode(jsonString) as Map<String, dynamic>;
      debugPrint('✅ Loaded localization for ${locale.languageCode}');
    } catch (e) {
      debugPrint('❌ Error loading localization for ${locale.languageCode}: $e');
      _localizedData = {};
    }
  }

  /// Translate a key to String
  String t(String key) {
    final value = _getValueFromKey(key);
    return value is String ? value : key;
  }

  /// Get a list from JSON
  List<dynamic> getList(String key) {
    final value = _getValueFromKey(key);
    return value is List ? value : [];
  }

  /// Get nested map/object
  Map<String, dynamic> getMap(String key) {
    final value = _getValueFromKey(key);
    return value is Map<String, dynamic> ? value : {};
  }

  /// Private helper to support nested keys with dot notation
  dynamic _getValueFromKey(String key) {
    dynamic current = _localizedData;
    final parts = key.split('.');
    for (final part in parts) {
      if (current is Map<String, dynamic> && current.containsKey(part)) {
        current = current[part];
      } else {
        return null;
      }
    }
    return current;
  }
}

/// Localization delegate required by Flutter
class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  bool isSupported(Locale locale) => ['en', 'si', 'ta'].contains(locale.languageCode);

  @override
  Future<AppLocalizations> load(Locale locale) async {
    final localizations = AppLocalizations(locale);
    await localizations.load();
    return localizations;
  }

  @override
  bool shouldReload(covariant LocalizationsDelegate<AppLocalizations> old) => false;
}
