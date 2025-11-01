import 'dart:convert';

import 'package:api_flutter/model/gated_community.dart';
import 'package:http/http.dart' as http;

class GatedService {
  static const String baseUrl = "http://localhost:8080/api/user";

  Future<bool> registerUser(UserGate userGate) async {
    final url = Uri.parse('$baseUrl/saveUser');
    final response = await http.post(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(userGate.toJson()),
    );
    return response.statusCode == 200 || response.statusCode == 201;
  }

  Future<http.Response> getAllUsers() {
    return http.get(Uri.parse("$baseUrl/getAllUsers"));
  }

  Future<http.Response> updateUser(UserGate userGate) async {
    final url = Uri.parse('$baseUrl/updateUser/${userGate.id}');
    final response = await http.put(
      url,
      headers: {"Content-Type": "application/json"},
      body: jsonEncode(userGate.toJson()),
    );
    return response;
  }

  Future<http.Response> deleteUser(int id) async {
    final url = Uri.parse("$baseUrl/DeleteUserById/$id");
    final response = await http.delete(url);
    return response;
  }
}
