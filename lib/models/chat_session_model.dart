import 'package:mysivi/models/message_model.dart';
import 'package:mysivi/models/user_model.dart';

class ChatSessionModel {
  final String id;
  final UserModel user;
  final MessageModel lastMessage;

  ChatSessionModel({
    required this.id,
    required this.user,
    required this.lastMessage,
  });
}
