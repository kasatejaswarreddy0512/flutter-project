import 'package:api_flutter/controller/gate_controller.dart';
import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/views/get_users_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class RegisterPage extends StatelessWidget {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final roleController = TextEditingController();

  RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the controller via dependency injection
    final RegisterController controller = Get.find<RegisterController>();

    return GetBuilder<RegisterController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text("Register")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: nameController,
                  decoration: const InputDecoration(labelText: "Name"),
                ),
                TextField(
                  controller: emailController,
                  decoration: const InputDecoration(labelText: "Email"),
                ),
                TextField(
                  controller: passwordController,
                  decoration: const InputDecoration(labelText: "Password"),
                ),
                TextField(
                  controller: roleController,
                  decoration: const InputDecoration(labelText: "Role"),
                ),
                const SizedBox(height: 20),
                ElevatedButton(
                  onPressed: () {
                    final user = UserGate(
                      name: nameController.text,
                      email: emailController.text,
                      password: passwordController.text,
                      role: roleController.text,
                    );

                    controller.registerUser(user).then((success) {
                      if (success) {
                        Get.snackbar("Success", "User Registered!");
                        Get.off(() => UserListScreen());
                      } else {
                        Get.snackbar("Error", "Registration Failed");
                      }
                    });
                  },
                  child: const Text("Register"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
