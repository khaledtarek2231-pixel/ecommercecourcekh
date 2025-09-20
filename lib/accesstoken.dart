import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;
import 'package:googleapis_auth/auth_io.dart';
import 'package:http/http.dart' as http;

Future<String> getAccessToken() async {
  final jsonString = await rootBundle.loadString('assets/service-account.json');
  final jsonMap = json.decode(jsonString);

  final credentials = ServiceAccountCredentials.fromJson(jsonMap);
  final scopes = ['https://www.googleapis.com/auth/firebase.messaging'];
  final client = await clientViaServiceAccount(credentials, scopes);

  final accessToken = client.credentials.accessToken.data;

  client.close();
  print("Access Token: $accessToken");

  return accessToken;
}

Future<void> sendAccessTokenToServer() async {
  final accessToken = await getAccessToken();

  final response = await http.post(
    Uri.parse(
        'https://yourdomain.com/api/receive_token.php'), // غيّر هذا بالرابط الحقيقي
    headers: {'Content-Type': 'application/json'},
    body: json.encode({'access_token': accessToken}),
  );

  print('Response from server: ${response.body}');
}
