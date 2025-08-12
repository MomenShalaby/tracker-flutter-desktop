import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/localization/app_localizations.dart';
import '../../../features/analytics/presentation/pages/analytics_page.dart';
import '../../../features/projects/presentation/pages/projects_page.dart';
import '../../../features/reports/presentation/pages/reports_page.dart';
import '../../../features/screenshots/presentation/pages/screenshots_page.dart';
import '../../../features/settings/presentation/pages/settings_page.dart';
import '../../../features/time_tracking/presentation/pages/time_tracking_page.dart';
import '../widgets/app_drawer.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _selectedIndex = 0;
  
  static const List<Widget> _pages = [
    DashboardPage(),
    TimeTrackingPage(),
    ProjectsPage(),
    ScreenshotsPage(),
    AnalyticsPage(),
    ReportsPage(),
    SettingsPage(),
  ];

  void _onDestinationSelected(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    
    return Scaffold(
      body: Row(
        children: [
          NavigationRail(
            selectedIndex: _selectedIndex,
            onDestinationSelected: _onDestinationSelected,
            extended: true,
            minExtendedWidth: 200,
            destinations: [
              NavigationRailDestination(
                icon: const Icon(Icons.dashboard_outlined),
                selectedIcon: const Icon(Icons.dashboard),
                label: Text(localizations.dashboard),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.timer_outlined),
                selectedIcon: const Icon(Icons.timer),
                label: Text(localizations.timeTracking),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.folder_outlined),
                selectedIcon: const Icon(Icons.folder),
                label: Text(localizations.projects),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.photo_camera_outlined),
                selectedIcon: const Icon(Icons.photo_camera),
                label: Text(localizations.screenshots),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.analytics_outlined),
                selectedIcon: const Icon(Icons.analytics),
                label: Text(localizations.analytics),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.assessment_outlined),
                selectedIcon: const Icon(Icons.assessment),
                label: Text(localizations.reports),
              ),
              NavigationRailDestination(
                icon: const Icon(Icons.settings_outlined),
                selectedIcon: const Icon(Icons.settings),
                label: Text(localizations.settings),
              ),
            ],
          ),
          const VerticalDivider(thickness: 1, width: 1),
          Expanded(
            child: _pages[_selectedIndex],
          ),
        ],
      ),
    );
  }
}

// Placeholder pages - these will be implemented
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context)!;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(localizations.dashboard),
        automaticallyImplyLeading: false,
      ),
      body: const Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.dashboard,
              size: 100,
              color: Colors.grey,
            ),
            SizedBox(height: 16),
            Text(
              'Dashboard Coming Soon',
              style: TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
                color: Colors.grey,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Track your productivity and view insights here',
              style: TextStyle(
                color: Colors.grey,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
