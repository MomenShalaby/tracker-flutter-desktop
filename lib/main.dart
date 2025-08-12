import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:window_manager/window_manager.dart';

import 'core/dependency_injection/injection.dart';
import 'core/localization/app_localizations.dart';
import 'core/theme/app_theme.dart';
import 'features/settings/presentation/bloc/settings_bloc.dart';
import 'shared/presentation/pages/splash_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize window manager for desktop
  await windowManager.ensureInitialized();
  
  WindowOptions windowOptions = const WindowOptions(
    size: Size(1200, 800),
    center: true,
    backgroundColor: Colors.transparent,
    skipTaskbar: false,
    titleBarStyle: TitleBarStyle.normal,
    windowButtonVisibility: true,
  );
  
  await windowManager.waitUntilReadyToShow(windowOptions, () async {
    await windowManager.show();
    await windowManager.focus();
  });

  // Initialize Hive database
  await Hive.initFlutter();
  
  // Initialize dependency injection
  await initializeDependencies();
  
  runApp(const ProductivityProApp());
}

class ProductivityProApp extends StatelessWidget {
  const ProductivityProApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SettingsBloc>(
          create: (context) => getIt<SettingsBloc>()..add(LoadSettingsEvent()),
        ),
      ],
      child: BlocBuilder<SettingsBloc, SettingsState>(
        builder: (context, settingsState) {
          return MaterialApp(
            title: 'ProductivityPro',
            debugShowCheckedModeBanner: false,
            
            // Theme configuration
            theme: AppTheme.lightTheme(
              customTheme: settingsState is SettingsLoadedState 
                  ? settingsState.settings.customTheme 
                  : null,
            ),
            darkTheme: AppTheme.darkTheme(
              customTheme: settingsState is SettingsLoadedState 
                  ? settingsState.settings.customTheme 
                  : null,
            ),
            themeMode: settingsState is SettingsLoadedState 
                ? settingsState.settings.themeMode 
                : ThemeMode.system,
                
            // Localization configuration
            localizationsDelegates: AppLocalizations.localizationsDelegates,
            supportedLocales: AppLocalizations.supportedLocales,
            locale: settingsState is SettingsLoadedState 
                ? settingsState.settings.locale 
                : null,
                
            home: const SplashPage(),
          );
        },
      ),
    );
  }
}
