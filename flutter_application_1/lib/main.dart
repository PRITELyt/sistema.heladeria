
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'screens/splash_screen.dart';
import 'theme/app_theme.dart';

void main() {
  runApp( const ProviderScope(
      child: MyApp(),
    ),
  );
}

  class MyApp extends ConsumerStatefulWidget {
    const MyApp({super.key});

    @override
    ConsumerState<MyApp> createState() => _MyAppState();
  }
// estado del app 
  class _MyAppState extends ConsumerState<MyApp> {
    ThemeMode _themeMode = ThemeMode.light;

    void _toggleTheme() {
      setState(() {
        _themeMode =
            _themeMode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
      });
    }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Misky Rolly',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _themeMode,
      home: SplashScreen(onToggleTheme: _toggleTheme),
    );
  }
}
