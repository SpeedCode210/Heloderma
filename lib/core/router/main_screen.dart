import 'package:flutter/material.dart';
import 'package:heloderma/core/services/app_analytics.dart';
import 'package:heloderma/core/theme/colors.dart' as HelodermaColors;
import 'package:heloderma/features/summary/presentation/screens/home_page.dart';
import 'package:heloderma/features/conditions/presentation/screens/folders_page.dart';
import 'package:heloderma/features/profile/presentation/screens/profile_page.dart';
import 'package:heloderma/features/treatments/presentation/screens/treatments_page.dart';

import 'package:heloderma/core/constants/icons.dart';

import 'package:heloderma/features/appointments/presentation/screens/calendar_page.dart';
import 'package:heloderma/l10n/app_localizations.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _mainScreenState();
}

class _mainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  static const _features = [
    'home',
    'conditions',
    'treatments',
    'appointments',
    'profile',
  ];

  static const List<Widget> _widgetOptions = <Widget>[
    HomePage(),
    FoldersPage(),
    TreatmentsPage(),
    CalendarPage(),
    ProfilePage(),
  ];

  @override
  void initState() {
    super.initState();
    AppAnalytics.screenView(_features[_selectedIndex]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Expanded(
              child: Container(
                decoration: BoxDecoration(
                  border: Border(
                    bottom: BorderSide(color: Colors.grey[300]!, width: 2),
                  ),
                ),
                child: _widgetOptions.elementAt(_selectedIndex),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: svgIcon('assets/navigation/nav-home.svg', size: 20),
            activeIcon: svgIcon(
              'assets/navigation/nav-home-active.svg',
              size: 20,
            ),
            label: l10n.navHome,
          ),
          BottomNavigationBarItem(
            icon: svgIcon('assets/navigation/nav-folders.svg', size: 20),
            activeIcon: svgIcon(
              'assets/navigation/nav-folders-active.svg',
              size: 20,
            ),
            label: l10n.navFolders,
          ),
          BottomNavigationBarItem(
            icon: svgIcon('assets/navigation/nav-treatments.svg', size: 20),
            activeIcon: svgIcon(
              'assets/navigation/nav-treatments-active.svg',
              size: 20,
            ),
            label: l10n.navTreatments,
          ),
          BottomNavigationBarItem(
            icon: svgIcon('assets/navigation/nav-calendar.svg', size: 20),
            activeIcon: svgIcon(
              'assets/navigation/nav-calendar-active.svg',
              size: 20,
            ),
            label: l10n.navCalendar,
          ),
          BottomNavigationBarItem(
            icon: svgIcon('assets/navigation/nav-profile.svg', size: 20),
            activeIcon: svgIcon(
              'assets/navigation/nav-profile-active.svg',
              size: 20,
            ),
            label: l10n.navProfile,
          ),
        ],
        backgroundColor: Colors.white,
        currentIndex: _selectedIndex,
        selectedItemColor: HelodermaColors.darkPink,
        unselectedItemColor: HelodermaColors.darkBlue,
        showUnselectedLabels: true,
        onTap: (index) {
          AppAnalytics.screenView(_features[index]);
          setState(() => _selectedIndex = index);
        },
        type: BottomNavigationBarType.fixed,
      ),
    );
  }
}
