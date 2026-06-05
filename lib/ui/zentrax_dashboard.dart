'''
import 'package:flutter/material.dart';
import 'package:proxypin/network/bin/configuration.dart';
import 'package:proxypin/network/bin/server.dart';
import 'package:proxypin/ui/configuration.dart';
import 'package:url_launcher/url_launcher.dart';

class ZentraxDashboard extends StatefulWidget {
  final Configuration configuration;
  final AppConfiguration appConfiguration;

  const ZentraxDashboard(this.configuration, this.appConfiguration, {super.key});

  @override
  State<ZentraxDashboard> createState() => _ZentraxDashboardState();
}

class _ZentraxDashboardState extends State<ZentraxDashboard> {
  bool _isCertificateInstalled = false;
  bool _isProxyRunning = false;
  ProxyServer? _proxyServer;

  @override
  void initState() {
    super.initState();
    _checkCertificate();
    _proxyServer = ProxyServer(widget.configuration);
  }

  Future<void> _checkCertificate() async {
    // This is a placeholder for the actual certificate check.
    // In a real implementation, this would involve checking the system's trust store.
    setState(() {
      _isCertificateInstalled = false; // Assume not installed for now
    });
  }

  void _installCertificate() {
    // This will open the proxy's local web server to install the certificate.
    launchUrl(Uri.parse('http://localhost:${widget.configuration.port}'));
  }

  void _confirmCertificateInstallation() {
    // Placeholder for re-checking the certificate status.
    setState(() {
      _isCertificateInstalled = true;
    });
  }

  void _toggleProxy() {
    if (_isProxyRunning) {
      _proxyServer?.stop();
    } else {
      _proxyServer?.start();
    }
    setState(() {
      _isProxyRunning = !_isProxyRunning;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            if (!_isCertificateInstalled)
              _buildCertificateInstaller()
            else
              _buildProxyControls(),
            const Spacer(),
            _buildSupportButtons(),
          ],
        ),
      ),
    );
  }

  Widget _buildCertificateInstaller() {
    return Column(
      children: [
        ElevatedButton(
          onPressed: _installCertificate,
          child: const Text('INSTALL CERTIFICATE'),
        ),
        const SizedBox(height: 20),
        ElevatedButton(
          onPressed: _confirmCertificateInstallation,
          child: const Text('I HAVE SUCCESSFULLY INSTALLED CERTIFICATE'),
        ),
      ],
    );
  }

  Widget _buildProxyControls() {
    return Column(
      children: [
        ElevatedButton(
          onPressed: _toggleProxy,
          style: ElevatedButton.styleFrom(
            backgroundColor: _isProxyRunning ? Colors.red : Colors.green,
            shape: const CircleBorder(),
            padding: const EdgeInsets.all(100),
          ),
          child: Text(_isProxyRunning ? 'STOP PROXY' : 'RUN ZENTRAX PROXY'),
        ),
      ],
    );
  }

  Widget _buildSupportButtons() {
    return Padding(
      padding: const EdgeInsets.only(bottom: 30.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          ElevatedButton(
            onPressed: () => launchUrl(Uri.parse('http://t.me/zentraxios')),
            child: const Text('Join Telegram'),
          ),
          ElevatedButton(
            onPressed: () => launchUrl(Uri.parse('http://t.me/zentraxofc')),
            child: const Text('Contact Support'),
          ),
        ],
      ),
    );
  }
}
''