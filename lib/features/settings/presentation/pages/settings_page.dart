import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';

import '../../../../core/localization/app_localizations.dart';
import '../../../../core/theme/app_theme.dart';
import '../bloc/settings_bloc.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.settings),
        automaticallyImplyLeading: false,
      ),
      body: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, state) {
          if (state is SettingsLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }
          
          if (state is SettingsErrorState) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Theme.of(context).colorScheme.error,
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Error loading settings',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(state.message),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {
                      context.read<SettingsBloc>().add(const LoadSettingsEvent());
                    },
                    child: Text(localizations.refresh),
                  ),
                ],
              ),
            );
          }
          
          if (state is SettingsLoadedState) {
            return SingleChildScrollView(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildGeneralSection(context, state.settings, localizations),
                  const SizedBox(height: 24),
                  _buildThemeSection(context, state.settings, localizations),
                  const SizedBox(height: 24),
                  _buildLanguageSection(context, state.settings, localizations),
                  const SizedBox(height: 24),
                  _buildPrivacySection(context, state.settings, localizations),
                ],
              ),
            );
          }
          
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  Widget _buildGeneralSection(
    BuildContext context,
    AppSettings settings,
    AppLocalizations localizations,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.generalSettings,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: Text('Enable Tracking'),
              subtitle: Text('Allow the app to track your time'),
              value: settings.trackingEnabled,
              onChanged: (value) {
                context
                    .read<SettingsBloc>()
                    .add(UpdateTrackingEnabledEvent(value));
              },
            ),
            SwitchListTile(
              title: Text('Auto Start Tracking'),
              subtitle: Text('Automatically start tracking when app opens'),
              value: settings.autoStartTracking,
              onChanged: (value) {
                // TODO: Implement auto start tracking
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildThemeSection(
    BuildContext context,
    AppSettings settings,
    AppLocalizations localizations,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.themeSettings,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text('Theme Mode'),
              subtitle: Text(_getThemeModeText(settings.themeMode)),
              trailing: DropdownButton<ThemeMode>(
                value: settings.themeMode,
                onChanged: (ThemeMode? value) {
                  if (value != null) {
                    context
                        .read<SettingsBloc>()
                        .add(UpdateThemeModeEvent(value));
                  }
                },
                items: [
                  DropdownMenuItem(
                    value: ThemeMode.system,
                    child: Text(localizations.systemMode),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.light,
                    child: Text(localizations.lightMode),
                  ),
                  DropdownMenuItem(
                    value: ThemeMode.dark,
                    child: Text(localizations.darkMode),
                  ),
                ],
              ),
            ),
            if (settings.customTheme != null) ...[
              const Divider(),
              ListTile(
                title: Text(localizations.customTheme),
                subtitle: Text('Customize app appearance'),
                trailing: IconButton(
                  icon: const Icon(Icons.palette),
                  onPressed: () => _showColorPicker(context, settings),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildLanguageSection(
    BuildContext context,
    AppSettings settings,
    AppLocalizations localizations,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.languageSettings,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            ListTile(
              title: Text('Language'),
              subtitle: Text(_getLanguageText(settings.locale)),
              trailing: DropdownButton<Locale>(
                value: settings.locale,
                onChanged: (Locale? value) {
                  if (value != null) {
                    context
                        .read<SettingsBloc>()
                        .add(UpdateLocaleEvent(value));
                  }
                },
                items: const [
                  DropdownMenuItem(
                    value: Locale('en', 'US'),
                    child: Text('English'),
                  ),
                  DropdownMenuItem(
                    value: Locale('ar', 'SA'),
                    child: Text('العربية'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildPrivacySection(
    BuildContext context,
    AppSettings settings,
    AppLocalizations localizations,
  ) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              localizations.privacySettings,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 16),
            SwitchListTile(
              title: Text('Enable Screenshots'),
              subtitle: Text('Capture screenshots during tracking'),
              value: settings.screenshotsEnabled,
              onChanged: (value) {
                context
                    .read<SettingsBloc>()
                    .add(UpdateScreenshotsEnabledEvent(value));
              },
            ),
            ListTile(
              title: Text('Screenshot Interval'),
              subtitle: Text('${settings.screenshotInterval} minutes'),
              trailing: Slider(
                value: settings.screenshotInterval.toDouble(),
                min: 1,
                max: 60,
                divisions: 59,
                label: '${settings.screenshotInterval} min',
                onChanged: (value) {
                  context
                      .read<SettingsBloc>()
                      .add(UpdateScreenshotIntervalEvent(value.round()));
                },
              ),
            ),
            ListTile(
              title: Text('Idle Threshold'),
              subtitle: Text('${settings.idleThreshold} minutes'),
              trailing: Slider(
                value: settings.idleThreshold.toDouble(),
                min: 1,
                max: 30,
                divisions: 29,
                label: '${settings.idleThreshold} min',
                onChanged: (value) {
                  context
                      .read<SettingsBloc>()
                      .add(UpdateIdleThresholdEvent(value.round()));
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  String _getThemeModeText(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.system:
        return 'System';
      case ThemeMode.light:
        return 'Light';
      case ThemeMode.dark:
        return 'Dark';
    }
  }

  String _getLanguageText(Locale locale) {
    switch (locale.languageCode) {
      case 'en':
        return 'English';
      case 'ar':
        return 'العربية';
      default:
        return 'English';
    }
  }

  void _showColorPicker(BuildContext context, AppSettings settings) {
    Color pickerColor = settings.customTheme?.primaryColor ?? Colors.blue;
    
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          title: const Text('Choose Color'),
          content: SingleChildScrollView(
            child: ColorPicker(
              pickerColor: pickerColor,
              onColorChanged: (Color color) {
                pickerColor = color;
              },
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: const Text('Cancel'),
            ),
            TextButton(
              onPressed: () {
                final customTheme = CustomThemeData(
                  primaryColor: pickerColor,
                  secondaryColor: pickerColor.withOpacity(0.7),
                  fontFamily: settings.customTheme?.fontFamily ?? 'Roboto',
                  borderRadius: settings.customTheme?.borderRadius ?? 8.0,
                );
                
                context
                    .read<SettingsBloc>()
                    .add(UpdateCustomThemeEvent(customTheme));
                
                Navigator.of(context).pop();
              },
              child: const Text('Apply'),
            ),
          ],
        );
      },
    );
  }
}
