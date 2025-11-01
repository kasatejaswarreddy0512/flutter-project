import 'package:api_flutter/controller/gate_controller.dart';
import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/views/get_users_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UpdateUser extends StatefulWidget {
  final UserGate user;

  const UpdateUser({super.key, required this.user});

  @override
  State<UpdateUser> createState() => _UpdateUserState();
}

class _UpdateUserState extends State<UpdateUser> {
  late RegisterController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<RegisterController>();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.setSelectedUser(widget.user);
    });
  }

  @override
  Widget build(BuildContext context) {
    return GetBuilder<RegisterController>(
      builder: (_) {
        return Scaffold(
          appBar: AppBar(title: const Text("Update User")),
          body: Padding(
            padding: const EdgeInsets.all(16),
            child: ListView(
              children: [
                TextField(
                  decoration: const InputDecoration(labelText: "Name"),
                  onChanged: (val) => controller.name = val,
                  controller: TextEditingController(text: controller.name),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Email"),
                  onChanged: (val) => controller.email = val,
                  controller: TextEditingController(text: controller.email),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Password"),
                  onChanged: (val) => controller.password = val,
                  controller: TextEditingController(text: controller.password),
                ),
                TextField(
                  decoration: const InputDecoration(labelText: "Role"),
                  onChanged: (val) => controller.role = val,
                  controller: TextEditingController(text: controller.role),
                ),
                const SizedBox(height: 30),
                ElevatedButton(
                  onPressed: () async {
                    final updatedUser = UserGate(
                      id: widget.user.id,
                      name: controller.name,
                      email: controller.email,
                      password: controller.password,
                      role: controller.role,
                    );

                    final success = await controller.updateUser(updatedUser);
                    if (success) {
                      Get.snackbar(
                        "Updated",
                        "User details updated successfully",
                        snackPosition: SnackPosition.BOTTOM,
                      );
                      Get.off(() => UserListScreen());
                    } else {
                      Get.snackbar(
                        "Error",
                        "Failed to update user",
                        snackPosition: SnackPosition.BOTTOM,
                      );
                    }
                  },
                  child: const Text("Update User"),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
