import 'package:api_flutter/controller/gate_controller.dart';
import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/views/get_update_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserListScreen extends StatelessWidget {
  UserListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Fetch users when screen loads
    final controller = Get.find<RegisterController>();
    controller.fetchUsers();

    return Scaffold(
      appBar: AppBar(title: const Text("All Users")),
      body: GetBuilder<RegisterController>(
        builder: (controller) {
          final data = controller.allUsers;

          if (data.isEmpty) {
            return const Center(child: Text("No users found"));
          }

          return SingleChildScrollView(
            padding: const EdgeInsets.all(12),
            child: Column(
              children: data.map((user) {
                return Container(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.grey.withOpacity(0.3),
                        blurRadius: 6,
                        offset: const Offset(0, 3),
                      ),
                    ],
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Left section: user details
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            user.name ?? "",
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          const SizedBox(height: 4),
                          Text(
                            user.email ?? "",
                            style: const TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),

                      // Right section: edit + delete buttons
                      Row(
                        children: [
                          IconButton(
                            icon: const Icon(Icons.edit, color: Colors.blue),
                            onPressed: () async {
                              await Get.to(() => UpdateUser(user: user));
                            },
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete, color: Colors.red),
                            onPressed: () {
                              _dialogPopUp(context, user);
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          );
        },
      ),
    );
  }
}

// Delete popup
Future<void> _dialogPopUp(BuildContext context, UserGate user) async {
  final controller = Get.find<RegisterController>();

  return showDialog(
    context: context,
    builder: (context) => AlertDialog(
      title: const Text("Confirm Delete"),
      content: Text("Are you sure you want to delete ${user.name}?"),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(context),
          child: const Text("Cancel"),
        ),
        TextButton(
          onPressed: () async {
            Navigator.pop(context);
            final success = await controller.deleteUser(user.id!);
            if (success) {
              Get.snackbar(
                "Deleted",
                "User deleted successfully",
                snackPosition: SnackPosition.BOTTOM,
              );
              controller.fetchUsers();
            } else {
              Get.snackbar(
                "Error",
                "Delete failed",
                snackPosition: SnackPosition.BOTTOM,
              );
            }
          },
          child: const Text("Delete"),
        ),
      ],
    ),
  );
}
