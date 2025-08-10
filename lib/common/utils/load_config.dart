import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

Future<Map<String, dynamic>> loadConfig() async {
  final String jsonString = await rootBundle.loadString('assets/config.json');
  return json.decode(jsonString);
}

// void main() async {
//   final config = await loadConfig();
//   print(config['apiBaseUrl']); // https://api.example.com
// }
