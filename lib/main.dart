import 'package:flutter/material.dart';
import 'package:proxypin/ui/zentrax_dashboard.dart';
import 'package:proxypin/network/bin/configuration.dart';
import 'package:proxypin/ui/configuration.dart';
import 'package:proxypin/utils/navigator.dart';
import 'package:proxypin/ui/component/chinese_font.dart';

void main() {
  runApp(const ZentraxApp());
}

class ZentraxApp extends StatefulWidget {
  const ZentraxApp({super.key});

  @override
  State<ZentraxApp> createState() => _ZentraxAppState();
}

class _ZentraxAppState extends State<ZentraxApp> {
  Widget home = const Scaffold(
    body: Center(child: CircularProgressIndicator()),
  );

  @override
  void initState() {
    super.initState();
    _loadConfig();
  }

  void _loadConfig() async {
    var configuration = await Configuration.instance;
    var appConfiguration = await AppConfiguration.instance;
    setState(() {
      home = ZentraxDashboard(configuration, appConfiguration);
    });
  }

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
}
