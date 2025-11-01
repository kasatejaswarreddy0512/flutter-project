import 'package:api_flutter/controller/gate_controller.dart';
import 'package:api_flutter/model/gated_community.dart';
import 'package:api_flutter/views/get_users_data.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class UdpateUser extends StatefulWidget {
  final UserGate user;
  const UdpateUser({super.key, required this.user});

  @override
  State<UdpateUser> createState() => _UdpateUserState();
}

class _UdpateUserState extends State<UdpateUser> {
  final RegisterController controller = RegisterController();
  late final TextEditingController nameCtrl, emailCtrl, passwordCtrl, roleCtrl;

  @override
  void initState() {
    super.initState();
    nameCtrl = TextEditingController(text: widget.user.name ?? "");
    emailCtrl = TextEditingController(text: widget.user.email ?? "");
    passwordCtrl = TextEditingController(text: widget.user.password ?? "");
    roleCtrl = TextEditingController(text: widget.user.role ?? "");
  }

  @override
  void dispose() {
    nameCtrl.dispose();
    emailCtrl.dispose();
    passwordCtrl.dispose();
    roleCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Update User")),
      body: Padding(
        padding: const EdgeInsets.all(12),
        child: ListView(
          children: [
            const SizedBox(height: 20),
            TextField(
              controller: nameCtrl,
              decoration: const InputDecoration(labelText: "Name"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: emailCtrl,
              decoration: const InputDecoration(labelText: "Email"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: passwordCtrl,
              decoration: const InputDecoration(labelText: "Password"),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: roleCtrl,
              decoration: const InputDecoration(labelText: "Role"),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                final updated = UserGate(
                  id: widget.user.id,
                  name: nameCtrl.text,
                  email: emailCtrl.text,
                  password: passwordCtrl.text,
                  role: roleCtrl.text,
                );

                controller.updateUser(context, updated).then((ok) {
                  if (ok) {
                    Get.snackbar(
                      "Updated",
                      "User details updated successfully",
                    );
                    Get.off(() => UserListScreen());
                  } else {
                    Get.snackbar("Error", "Failed to update user");
                  }
                });
              },
              child: const Text("Update User"),
            ),
          ],
        ),
      ),
    );
  }
}
