import 'package:api_flutter/controller/gate_controller.dart';
import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/views/get_update_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UserListScreen extends StatelessWidget {
  final RegisterController controller = Get.put(RegisterController());

  UserListScreen({super.key}) {
    controller.fetchUsers(); // fetch users on init
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text("All Users")),
    body: Obx(() {
      final data = controller.allUsers;

      if (controller.allUsers.isEmpty) {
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

                  // Right section: edit + delete
                  Row(
                    children: [
                      IconButton(
                        icon: const Icon(Icons.edit, color: Colors.blue),
                        onPressed: () {
                          Get.to(() => UdpateUser(user: user));
                        },
                      ),
                      IconButton(
                        icon: const Icon(Icons.delete, color: Colors.red),
                        onPressed: () {
                          _dialogPopUp(context, user).then((confirm) {
                            if (confirm == true) {
                              controller.deleteUser(user.id!).then((success) {
                                if (success) {
                                  Get.snackbar(
                                    "Deleted",
                                    "User deleted successfully",
                                  );
                                } else {
                                  Get.snackbar("Error", "Delete failed");
                                }
                              });
                            }
                          });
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
    }),
  );

  Future<bool?> _dialogPopUp(BuildContext context, UserGate u) {
    return showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Confirm Delete"),
        content: Text("Are you sure you want to delete ${u.name}?"),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context, false),
            child: const Text("Cancel"),
          ),
          TextButton(
            onPressed: () => Navigator.pop(context, true),
            child: const Text("Delete"),
          ),
        ],
      ),
    );
  }
}
