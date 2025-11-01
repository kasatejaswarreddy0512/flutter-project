import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/services/gated_service.dart';
import 'package:get/get.dart';
import 'dart:convert';

class RegisterController extends GetxController {
  final GatedService gatedService = GatedService();
  List<UserGate> allUsers = [];
  UserGate? selectedUser;

  bool isLoading = false;

  // Fields for register/update

  String name = '';
  String email = '';
  String password = '';
  String role = '';

  // Set fields for edit mode
  void setSelectedUser(UserGate user) {
    selectedUser = user;
    name = user.name ?? '';
    email = user.email ?? '';
    password = user.password ?? '';
    role = user.role ?? '';
    update();
  }

  // Clear fields for add mode
  void clearFields() {
    name = '';
    email = '';
    password = '';
    role = '';
    update();
  }

  // Register a new user
  Future<UserGate?> registerUser(UserGate user) async {
    isLoading = true;

    final response = await gatedService.registerUser(user);

    UserGate? createdUser;
    if (response.statusCode == 201) {
      final data = jsonDecode(response.body);
      createdUser = UserGate.fromMap(data);
      allUsers.add(createdUser);
    }

    isLoading = false;
    update();
    return createdUser;
  }

  // Update existing user
  Future<bool> updateUser(UserGate userGate) async {
    final response = await gatedService.updateUser(userGate);
    if (response.statusCode == 200) {
      final index = allUsers.indexWhere((u) => u.id == userGate.id);
      if (index != -1) allUsers[index] = userGate;
      update();
      return true;
    }
    return false;
  }

  // Delete a user
  Future<bool> deleteUser(int id) async {
    final response = await gatedService.deleteUser(id);
    if (response.statusCode == 200) {
      allUsers.removeWhere((u) => u.id == id);
      update();
      return true;
    }
    return false;
  }

  // Fetch all users
  Future<void> fetchUsers() async {
    final response = await gatedService.getAllUsers();
    if (response.statusCode == 200 || response.statusCode == 302) {
      final data = jsonDecode(response.body) as List;
      allUsers.assignAll(data.map((e) => UserGate.fromMap(e)).toList());
      update();
    }
  }
}
