import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mysivi/controllers/user_controller.dart';
import 'package:mysivi/widgets/user_tile.dart';

class UsersListView extends StatelessWidget {
  const UsersListView({super.key});

  @override
  Widget build(BuildContext context) {
    final UserController controller = Get.put(UserController());

    return Scaffold(
      body: Obx(() {
        if (controller.users.isEmpty) {
          return const Center(child: Text("No users yet"));
        }
        return ListView.builder(
          key: const PageStorageKey('users_list'),
          padding: const EdgeInsets.only(bottom: 80), 
          itemCount: controller.users.length,
          itemBuilder: (context, index) {
            return UserTile(user: controller.users[index]);
          },
        );
      }),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddUserDialog(context, controller),
        backgroundColor: const Color(0xFF4169FF),
        elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(100),
          ),
        child: const Icon(Icons.add, color: Colors.white, size: 28)
      ),
    );
  }

  void _showAddUserDialog(BuildContext context, UserController controller) {
    final TextEditingController nameController = TextEditingController();
    Get.dialog(
      AlertDialog(
        title: const Text("Add New User"),
        content: TextField(
          controller: nameController,
          decoration: const InputDecoration(hintText: "Enter Name"),
          autofocus: true,
        ),
        actions: [
          TextButton(onPressed: () => Get.back(), child: const Text("Cancel")),
          ElevatedButton(
            onPressed: () {
              controller.addUser(nameController.text);
              Get.back();
            },
            child: const Text("Add"),
          ),
        ],
      )
    );
  }
}
