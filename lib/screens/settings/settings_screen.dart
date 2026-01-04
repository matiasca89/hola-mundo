import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../providers/auth_provider.dart';
import '../../providers/theme_provider.dart';
import '../../providers/locale_provider.dart';
import 'package:flutter_gen/gen_l10n/app_localizations.dart';
import 'package:currency_picker/currency_picker.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final authProvider = Provider.of<AuthProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final localeProvider = Provider.of<LocaleProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settings),
      ),
      body: ListView(
        children: [
          // Profile Section
          ListTile(
            leading: const Icon(Icons.person),
            title: Text(l10n.profile),
            subtitle: Text(authProvider.user?.email ?? ''),
          ),
          const Divider(),

          // Dark Mode
          SwitchListTile(
            secondary: Icon(
              themeProvider.isDarkMode ? Icons.dark_mode : Icons.light_mode,
            ),
            title: Text(l10n.darkMode),
            value: themeProvider.isDarkMode,
            onChanged: (value) {
              themeProvider.toggleTheme();
            },
          ),

          // Language
          ListTile(
            leading: const Icon(Icons.language),
            title: Text(l10n.language),
            subtitle: Text(localeProvider.locale.languageCode == 'es' ? 'Español' : 'English'),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => SimpleDialog(
                  title: Text(l10n.language),
                  children: [
                    SimpleDialogOption(
                      onPressed: () {
                        localeProvider.setLocale(const Locale('es'));
                        Navigator.pop(context);
                      },
                      child: const Text('Español'),
                    ),
                    SimpleDialogOption(
                      onPressed: () {
                        localeProvider.setLocale(const Locale('en'));
                        Navigator.pop(context);
                      },
                      child: const Text('English'),
                    ),
                  ],
                ),
              );
            },
          ),

          // Currency
          ListTile(
            leading: const Icon(Icons.attach_money),
            title: Text(l10n.currency),
            subtitle: Text(authProvider.userProfile?.currencyCode ?? 'UYU'),
            onTap: () {
              showCurrencyPicker(
                context: context,
                onSelect: (Currency currency) {
                  if (authProvider.userProfile != null) {
                    authProvider.updateProfile(
                      authProvider.userProfile!.copyWith(
                        currencyCode: currency.code,
                      ),
                    );
                  }
                },
              );
            },
          ),

          const Divider(),

          // Export Data
          ListTile(
            leading: const Icon(Icons.download),
            title: Text(l10n.export),
            onTap: () {
              // TODO: Implement export
            },
          ),

          const Divider(),

          // Sign Out
          ListTile(
            leading: const Icon(Icons.logout, color: Colors.red),
            title: Text(
              l10n.signOut,
              style: const TextStyle(color: Colors.red),
            ),
            onTap: () {
              showDialog(
                context: context,
                builder: (context) => AlertDialog(
                  title: Text(l10n.signOut),
                  content: Text(l10n.areYouSure),
                  actions: [
                    TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: Text(l10n.cancel),
                    ),
                    TextButton(
                      onPressed: () {
                        authProvider.signOut();
                        Navigator.pop(context);
                      },
                      child: Text(l10n.yes),
                    ),
                  ],
                ),
              );
            },
          ),
        ],
      ),
    );
  }
}
