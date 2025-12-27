class MessageModel {
  final String id;
  final String text;
  final String senderId;
  final bool isMe;
  final DateTime timestamp;

  MessageModel({
    required this.id,
    required this.text,
    required this.senderId,
    required this.isMe,
    required this.timestamp,
  });
}
