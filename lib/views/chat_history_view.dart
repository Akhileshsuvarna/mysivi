import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mysivi/controllers/chat_controller.dart';
import 'package:mysivi/widgets/avatar_circle.dart';
import 'package:mysivi/views/chat_screen.dart';
import 'package:intl/intl.dart';

class ChatHistoryView extends StatelessWidget {
  const ChatHistoryView({super.key});

  @override
  Widget build(BuildContext context) {
    final ChatController controller = Get.find<ChatController>();

    return Scaffold(
      body: Obx(() {
        if (controller.chatSessions.isEmpty) {
          return const Center(child: Text("No chat history"));
        }
        return ListView.builder(
         key: const PageStorageKey('chat_history'),
          padding: const EdgeInsets.only(bottom: 80),
          itemCount: controller.chatSessions.length,
          itemBuilder: (context, index) {
            final session = controller.chatSessions[index];
            return ListTile(
              // leading: AvatarCircle(
              //   name: session.user.name,
              //   colourId: Colors.green,
              // ),
              leading:   Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: Colors.green.withOpacity(0.85),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    session.user.name[0].toUpperCase(),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              title: Text(
                session.user.name,
                style: const TextStyle(fontWeight: FontWeight.bold),
              ),
              subtitle: Text(
                session.lastMessage.text,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(color: Colors.grey.shade600),
              ),
              trailing: Text(
                DateFormat('HH:mm').format(session.lastMessage.timestamp),
                style: const TextStyle(fontSize: 12),
              ),
              onTap: () {
                Get.to(() => ChatScreen(user: session.user));
              },
            );
          },
        );
      }),
    );
  }
}
