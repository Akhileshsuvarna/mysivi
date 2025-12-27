import 'package:flutter_test/flutter_test.dart';
import 'package:get/get.dart';
import 'package:mysivi/controllers/chat_controller.dart';
import 'package:mysivi/models/user_model.dart';

void main() {
  test('ChatController sends message correctly', () {
    final controller = Get.put(ChatController());
    final user = UserModel(id: '123', name: 'Test User');
    
    // Send a message
    controller.sendMessage('Hello', user);
    
    // Verify message added to list
    final messages = controller.getMessagesForUser(user.id);
    expect(messages.length, 1);
    expect(messages.first.text, 'Hello');
    expect(messages.first.isMe, true);
    
    // Verify history updated
    expect(controller.chatSessions.length, 1);
    expect(controller.chatSessions.first.lastMessage.text, 'Hello');
  });
}
