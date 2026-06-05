
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:proxypin/network/bin/configuration.dart';
import 'package:proxypin/ui/configuration.dart';
import 'package:proxypin/ui/zentrax_dashboard.dart';
import 'package:proxypin/utils/desktop_support.dart';
import 'package:proxypin/utils/navigator.dart';
import 'package:proxypin/utils/platform.dart';

void main(List<String> args) async {
  WidgetsFlutterBinding.ensureInitialized();

  var instance = AppConfiguration.instance;
  var configuration = Configuration.instance;

  var appConfiguration = await instance;
  if (Platforms.isDesktop()) {
    await DesktopSupport.initialize(appConfiguration);
  }

  runApp(ZentraxApp(ZentraxDashboard(await configuration, appConfiguration), appConfiguration));
}

class ZentraxApp extends StatelessWidget {
  final Widget home;
  final AppConfiguration appConfiguration;

  const ZentraxApp(this.home, this.appConfiguration, {super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Zentrax Proxy',
      debugShowCheckedModeBanner: false,
      navigatorKey: navigatorHelper.navigatorKey,
      theme: theme(),
      home: home,
    );
  }

  ThemeData theme() {
    return ThemeData(
      brightness: Brightness.dark,
      primaryColor: const Color(0xFF00FF00), // Neon Green
      colorScheme: const ColorScheme.dark(
        primary: Color(0xFF00FF00), // Neon Green
        secondary: Color(0xFFDC143C), // Crimson Red
        surface: Color(0xFF121212), // Dark Grey
        background: Color(0xFF121212), // Dark Grey
      ),
      scaffoldBackgroundColor: const Color(0xFF121212), // Dark Grey
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          foregroundColor: Colors.white,
          backgroundColor: const Color(0xFF00FF00), // Neon Green
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFF00FF00)), // Neon Green
          ),
        ),
      ),
    );
  }
}
