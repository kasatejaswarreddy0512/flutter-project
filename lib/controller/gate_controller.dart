import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/services/gated_service.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:convert';

class RegisterController extends GetxController {
  final GatedService gatedService = GatedService();
  RxList<UserGate> allUsers = <UserGate>[].obs;

  RxBool isLoading = false.obs;

  Future<bool> registerUser(UserGate user) async {
    isLoading.value = true;
    final success = await gatedService.registerUser(user);
    isLoading.value = false;
    return success;
  }

  //get All Users
  Future<void> fetchUsers() async {
    final response = await gatedService.getAllUsers();
    if (response.statusCode == 200 || response.statusCode == 302) {
      final data = jsonDecode(response.body) as List;
      allUsers.assignAll(data.map((e) => UserGate.fromMap(e)).toList());
    } else {
      print("Failed to load users: ${response.body}");
    }
  }

  //  Update user
  Future<bool> updateUser(BuildContext context, UserGate userGate) async {
    final response = await gatedService.updateUser(userGate);

    if (response.statusCode == 200) {
      final index = allUsers.indexWhere((user) => user.id == userGate.id);
      if (index != -1) {
        allUsers[index] = userGate;
        update();
      }
      return true;
    } else {
      print("Update failed: ${response.body}");
      return false;
    }
  }

  Future<bool> deleteUser(int id) async {
    final response = await gatedService.deleteUser(id);

    if (response.statusCode == 200) {
      allUsers.removeWhere((user) => user.id == id);
      update();
      return true;
    } else {
      print("Delete failed: ${response.body}");
      return false;
    }
  }
}
