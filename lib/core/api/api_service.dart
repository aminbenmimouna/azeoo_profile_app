import 'dart:convert';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:http/http.dart' as http;

class ApiService {
  final Uri _base = Uri.parse(dotenv.env["apiBaseUrl"].toString());

  final String _authToken = dotenv.env["token"].toString();

  Future<Map<String, dynamic>> getMe({required String userId}) async {
    final url = Uri.parse('${_base.toString()}/users/me');

    final headers = {
      'Accept-Language': 'fr-FR',
      'X-User-Id': userId,
      'Authorization': 'Bearer $_authToken',
      'Content-Type': 'application/json',
    };

    print(' headers: $headers');

    final response = await http.get(url, headers: headers);

    print('status: ${response.statusCode}, body: ${response.body}');

    if (response.statusCode == 200) {
      final decoded = json.decode(response.body);
      if (decoded is Map<String, dynamic>) return decoded;
      return {'data': decoded};
    }

    throw ApiException(statusCode: response.statusCode, body: response.body);
  }
}

class ApiException implements Exception {
  final int statusCode;
  final String body;
  ApiException({required this.statusCode, required this.body});

  @override
  String toString() => 'ApiException $statusCode : $body';
}
