import 'package:material_ui/material_ui.dart';

import 'screens/alterbook_dashboard_screen.dart';
import 'screens/auth_screen.dart';
import 'screens/calculator_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/guide_screen.dart';
import 'screens/history_screen.dart';
import 'screens/welcome_screen.dart';
import 'theme/app_theme.dart';

class RainWaterApp extends StatefulWidget {
  const RainWaterApp({super.key});

  @override
  State<RainWaterApp> createState() => _RainWaterAppState();
}

class _RainWaterAppState extends State<RainWaterApp> {
  final ThemeMode _themeMode = ThemeMode.system;
  bool _showWelcome = true;
  Map<String, dynamic>? _currentUser;
  int _selectedIndex = 0;

  void _openAuth(BuildContext context, {required bool isRegister}) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AuthScreen(
          initialRegister: isRegister,
          onAuthenticated: (user, token) {
            setState(() {
              _currentUser = user;
              _showWelcome = false;
            });
            Navigator.of(context).pop();
          },
        ),
      ),
    );
  }

  void _logout() {
    setState(() {
      _currentUser = null;
      _showWelcome = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final destinations = <Widget>[
      DashboardScreen(onCalculate: () => setState(() => _selectedIndex = 1)),
      const CalculatorScreen(),
    const HistoryScreen(),
      const GuideScreen(),
    ];

    return MaterialApp(
      title: 'RainWater Calculator',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: _showWelcome
          ? Builder(
              builder: (ctx) => WelcomeScreen(
                onGetStarted: () => _openAuth(ctx, isRegister: true),
                onSignIn: () => _openAuth(ctx, isRegister: false),
              ),
            )
          : (_currentUser != null
              ? AlterbookDashboardScreen(
                  user: _currentUser!,
                  onLogout: _logout,
                )
              : Scaffold(
                  body: IndexedStack(index: _selectedIndex, children: destinations),
                  bottomNavigationBar: NavigationBar(
                    selectedIndex: _selectedIndex,
                    onDestinationSelected: (index) => setState(() => _selectedIndex = index),
                    destinations: const [
                      NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                      NavigationDestination(icon: Icon(Icons.calculate_outlined), selectedIcon: Icon(Icons.calculate), label: 'Calculate'),
                      NavigationDestination(icon: Icon(Icons.history_outlined), selectedIcon: Icon(Icons.history), label: 'History'),
                      NavigationDestination(icon: Icon(Icons.menu_book_outlined), selectedIcon: Icon(Icons.menu_book), label: 'Guide'),
                    ],
                  ),
                )),
    );
  }
}
