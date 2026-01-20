import 'package:loyaltyapp/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import '../../main.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  bool _notificationsEnabled = true;

  @override
  Widget build(BuildContext context) {
    final t = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(t.t('settings')),
        centerTitle: true,
      ),
      body: ListView(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              t.t('settings_header'),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          SwitchListTile(
            title: Text(t.t('notifications')),
            subtitle: Text(t.t('notifications_desc')),
            value: _notificationsEnabled,
            activeColor: Colors.deepPurple,
            onChanged: (value) {
              setState(() {
                _notificationsEnabled = value;
              });
            },
          ),
          ListTile(
            title: Text(t.t('language')),
            subtitle: Text(t.t('language_desc')),
            trailing: const Icon(Icons.arrow_forward_ios, size: 16),
            onTap: _showLanguagePicker,
          ),
          const Divider(),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            child: Text(
              t.t('app_info'),
              style: const TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
          ),
          _buildSheetTile(
            context,
            t.t('about_us'),
            () => _showDescriptionPopup(
              t.t('about_us'),
              t.t('about_us_content'),
            ),
          ),
          _buildSheetTile(
            context,
            t.t('terms_conditions'),
            () => _showDescriptionPopup(
              t.t('terms_conditions'),
              t.t('terms_content'),
            ),
          ),
          _buildSheetTile(
            context,
            t.t('privacy_policy'),
            () => _showDescriptionPopup(
              t.t('privacy_policy'),
              t.t('privacy_content'),
            ),
          ),
          ListTile(
            title: Text(t.t('version')),
            subtitle: Text(t.t('tap_more_info')),
            onTap: () {
              _showDescriptionPopup(
                t.t('app_version'),
                t.t('version_desc'),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildSheetTile(
      BuildContext context, String title, VoidCallback callback) {
    return ListTile(
      title: Text(title),
      trailing:
          const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: callback,
    );
  }

  void _showDescriptionPopup(String title, String description) {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title,
                  style: const TextStyle(
                      fontSize: 20, fontWeight: FontWeight.bold)),
              const SizedBox(height: 12),
              Text(description),
            ],
          ),
        );
      },
    );
  }

  // 🔹 LANGUAGE PICKER
  void _showLanguagePicker() {
    showModalBottomSheet(
      context: context,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(18)),
      ),
      builder: (_) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _languageTile('English', const Locale('en')),
            _languageTile('සිංහල', const Locale('si')),
            _languageTile('தமிழ்', const Locale('ta')),
          ],
        );
      },
    );
  }

  Widget _languageTile(String title, Locale locale) {
    return ListTile(
      title: Text(title),
      onTap: () {
        MyApp.of(context).changeLanguage(locale);
        Navigator.pop(context);
      },
    );
  }
}
