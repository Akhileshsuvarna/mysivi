import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mysivi/models/user_model.dart';
import 'package:uuid/uuid.dart';

class UserController extends GetxController {
  var users = <UserModel>[].obs;
  final Uuid _uuid = const Uuid();

  @override
  void onInit() {
    super.onInit();
    users.add(UserModel(id: 'Akhilesh', name: 'Akhilesh(Myself)'));
  }

  void addUser(String name) {
    if (name.trim().isEmpty) return;
    final newUser = UserModel(
      id: _uuid.v4(),
      name: name,
    );
    users.add(newUser);
    Get.snackbar(
      "User Added", 
      "$name has been added to the list",
      snackPosition: SnackPosition.BOTTOM,
      backgroundColor: Colors.black87,
      colorText: Colors.white,
      margin: const EdgeInsets.all(16),
      borderRadius: 8,
    );
  }
}
