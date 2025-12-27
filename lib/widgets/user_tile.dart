import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mysivi/models/user_model.dart';
import 'package:mysivi/widgets/avatar_circle.dart';
import 'package:mysivi/views/chat_screen.dart';

class UserTile extends StatelessWidget {
  final UserModel user;

  const UserTile({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: SizedBox(  width: 48,
          height: 48,child: AvatarCircle(name: user.name)),
      title: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(user.name, style: const TextStyle(fontWeight: FontWeight.w600)),
          Text("online", style: const TextStyle(color: Colors.grey))
        ],
      ),
      onTap: () {
        Get.to(() => ChatScreen(user: user));
      },
    );
  }
}
