import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mysivi/controllers/chat_controller.dart';
import 'package:mysivi/models/user_model.dart';
import 'package:mysivi/widgets/chat_bubble.dart';

class ChatScreen extends StatefulWidget {
  final UserModel user;

  const ChatScreen({super.key, required this.user});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final TextEditingController _textController = TextEditingController();
  final ScrollController _scrollController = ScrollController();
  late ChatController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.find<ChatController>();
  }

  void _scrollToBottom() {
    if (_scrollController.hasClients) {
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent + 100, // Extra padding
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final messages = controller.getMessagesForUser(widget.user.id);

    ever(messages, (_) => Future.delayed(const Duration(milliseconds: 100), _scrollToBottom));

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.user.name),
      ),
      body: Column(
        children: [
          Expanded(
            child: Obx(() {
              if (messages.isEmpty) {
                return const Center(child: Text("Say Hello!"));
              }
              return ListView.builder(
                controller: _scrollController,
                itemCount: messages.length,
                padding: const EdgeInsets.all(16),
                itemBuilder: (context, index) {
                  return ChatBubble(
                    message: messages[index],
                    senderName: widget.user.name,
                  );
                },
              );
            }),
          ),
          Obx(() => controller.isLoading.value 
            ? const Padding(
                padding: EdgeInsets.all(8.0),
                child: LinearProgressIndicator(minHeight: 2),
              )
            : const SizedBox.shrink()
          ),
          _buildInputArea(),
        ],
      ),
    );
  }

  Widget _buildInputArea() {
    return Container(
      padding: const EdgeInsets.all(8),
      color: Colors.white,
      child: SafeArea(
        child: Row(
          children: [
            Expanded(
              child: TextField(
                controller: _textController,
                decoration: InputDecoration(
                  hintText: "Type a message...",
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(24),
                    borderSide: BorderSide.none,
                  ),
                  filled: true,
                  fillColor: Colors.grey.shade200,
                  contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                ),
                textCapitalization: TextCapitalization.sentences,
              ),
            ),
            const SizedBox(width: 8),
            FloatingActionButton(
              mini: true,
              onPressed: () {
                if (_textController.text.trim().isNotEmpty) {
                  controller.sendMessage(_textController.text, widget.user);
                  _textController.clear();
                  _scrollToBottom();
                }
              },
              child: const Icon(Icons.send),
            ),
          ],
        ),
      ),
    );
  }
}
