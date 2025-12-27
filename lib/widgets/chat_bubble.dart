import 'package:flutter/material.dart';
import 'package:mysivi/models/message_model.dart';
import 'package:mysivi/widgets/avatar_circle.dart';

class ChatBubble extends StatelessWidget {
  final MessageModel message;
  final String? senderName;

  const ChatBubble({super.key, required this.message, this.senderName});

  @override
  Widget build(BuildContext context) {
    if (message.isMe) {
      return _buildMyMessage();
    } else {
      return _buildReceiverMessage();
    }
  }

  Widget _buildMyMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.blue,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomLeft: Radius.circular(16),
                ),
              ),
              child: Text(
                message.text,
                style: const TextStyle(color: Colors.white),
              ),
            ),
          ),
          const SizedBox(width: 8),
          AvatarCircle(name: "Me", radius: 16,colourId: Colors.purple,),
        ],
      ),
    );
  }

  Widget _buildReceiverMessage() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          AvatarCircle(name: senderName ?? "?", radius: 16,colourId: Colors.purple,),
          const SizedBox(width: 8),
          Flexible(
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade200,
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(16),
                  topRight: Radius.circular(16),
                  bottomRight: Radius.circular(16),
                ),
              ),
              child: Text(
                message.text,
                style: const TextStyle(color: Colors.black87),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
