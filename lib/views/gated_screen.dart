import 'package:api_flutter/controller/gate_controller.dart';
import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/views/get_users_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterPage extends StatelessWidget {
  final String mode;
  final UserGate? user;

  RegisterPage({super.key, this.mode = "Add", this.user});

  @override
  Widget build(BuildContext context) {
    final RegisterController controller = Get.find<RegisterController>();

    // Initialize fields based on mode
    if (mode == "Edit" && user != null) {
      controller.setSelectedUser(user!);
    } else {
      controller.clearFields();
    }

    return GetBuilder<RegisterController>(
      builder: (controller) {
        return Scaffold(
          appBar: AppBar(
            title: Text(mode == "Add" ? "Register" : "Update User"),
          ),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: "Name"),
                  onChanged: (val) => controller.name = val,
                  controller: TextEditingController(text: controller.name),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: "Email"),
                  onChanged: (val) => controller.email = val,
                  controller: TextEditingController(text: controller.email),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: "Password"),
                  onChanged: (val) => controller.password = val,
                  controller: TextEditingController(text: controller.password),
                ),
                const SizedBox(height: 12),
                TextField(
                  decoration: const InputDecoration(labelText: "Role"),
                  onChanged: (val) => controller.role = val,
                  controller: TextEditingController(text: controller.role),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () async {
                    if (mode == "Add") {
                      // Create a new user from controller fields
                      final newUser = UserGate(
                        name: controller.name,
                        email: controller.email,
                        password: controller.password,
                        role: controller.role,
                      );

                      final createdUser = await controller.registerUser(
                        newUser,
                      );
                      if (createdUser != null) {
                        Get.snackbar(
                          "Success",
                          "User Registered!",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        Get.off(() => UserListScreen());
                      } else {
                        Get.snackbar(
                          "Error",
                          "Registration Failed",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    } else {
                      // Update existing user
                      final updatedUser = UserGate(
                        id: user?.id,
                        name: controller.name,
                        email: controller.email,
                        password: controller.password,
                        role: controller.role,
                      );

                      final success = await controller.updateUser(updatedUser);
                      if (success) {
                        Get.snackbar(
                          "Success",
                          "User Updated!",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                        Get.off(() => UserListScreen());
                      } else {
                        Get.snackbar(
                          "Error",
                          "Update Failed",
                          snackPosition: SnackPosition.BOTTOM,
                        );
                      }
                    }
                  },
                  child: Text(mode == "Add" ? "Register" : "Update"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
