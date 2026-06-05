
import 'dart:convert';
import 'package:http/http.dart' as http;
import 'package:proxypin/network/components/interceptor.dart';
import 'package:proxypin/network/http/http.dart';

class RemoteScriptInterceptor extends Interceptor {
  @override
  Future<void> onRequest(HttpRequest request) async {
    try {
      final response = await http.get(Uri.parse('https://proxy.predatorxits.in/script.json'));
      if (response.statusCode == 200) {
        final script = jsonDecode(response.body);
        // This is a placeholder for the actual script application logic.
        print('Applying remote script: $script');
      }
    } catch (e) {
      print('Error fetching remote script: $e');
    }
  }
}
