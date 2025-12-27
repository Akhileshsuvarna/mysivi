import 'dart:math';
import 'package:get/get.dart';
import 'package:mysivi/core/network/api_client.dart';
import 'package:mysivi/models/chat_session_model.dart';
import 'package:mysivi/models/message_model.dart';
import 'package:mysivi/models/user_model.dart';
import 'package:uuid/uuid.dart';

class ChatController extends GetxController {
  final ApiClient _apiClient = ApiClient();
  final Uuid _uuid = const Uuid();

  var messages = <String, RxList<MessageModel>>{}.obs;

  var chatSessions = <ChatSessionModel>[].obs;
  
  var isLoading = false.obs;

  void sendMessage(String text, UserModel receiver) {
    if (text.trim().isEmpty) return;

    final newMessage = MessageModel(
      id: _uuid.v4(),
      text: text,
      senderId: 'Akhielsh',
      isMe: true,
      timestamp: DateTime.now(),
    );

    _addMessage(receiver.id, newMessage);
    _updateHistory(receiver, newMessage);

    _fetchReply(receiver);
  }

  void _addMessage(String userId, MessageModel message) {
    if (!messages.containsKey(userId)) {
      messages[userId] = <MessageModel>[].obs;
    }
    messages[userId]!.add(message);
  }

  void _updateHistory(UserModel user, MessageModel lastMessage) {
    final index = chatSessions.indexWhere((s) => s.user.id == user.id);
    if (index != -1) {
      chatSessions.removeAt(index);
    }
    chatSessions.insert(0, ChatSessionModel(
      id: _uuid.v4(),
      user: user,
      lastMessage: lastMessage,
    ));
  }

  Future<void> _fetchReply(UserModel receiver) async {
    isLoading.value = true;
    try {
      final response = await _apiClient.dio.get('https://dummyjson.com/comments?limit=1&skip=${Random().nextInt(100)}');
      
      if (response.statusCode == 200) {
        final data = response.data;
        if (data['comments'] != null && (data['comments'] as List).isNotEmpty) {
          final commentText = data['comments'][0]['body'];
          
          final replyMessage = MessageModel(
            id: _uuid.v4(),
            text: commentText,
            senderId: receiver.id,
            isMe: false,
            timestamp: DateTime.now(),
          );

          await Future.delayed(const Duration(seconds: 1));
          
          _addMessage(receiver.id, replyMessage);
          _updateHistory(receiver, replyMessage);
        }
      }
    } catch (_) {
    } finally {
      isLoading.value = false;
    }
  }

  RxList<MessageModel> getMessagesForUser(String userId) {
    if (!messages.containsKey(userId)) {
      messages[userId] = <MessageModel>[].obs;
    }
    return messages[userId]!;
  }
}
