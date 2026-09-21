import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:learnease_client/learnease_client.dart';
import 'package:provider/provider.dart';

import '../../../../core/resources/app_colors.dart';
import '../../../../core/resources/app_text_styles.dart';
import '../providers/chat_provider.dart';

/// Chat panel for the live class session (POC ch.6.3).
///
/// Renders room history from [ChatProvider]: participant bubbles plus
/// `isSystem` notices (session started, observer joined).
@RoutePage()
class WhiteboardChatPage extends StatefulWidget {
  const WhiteboardChatPage({super.key});

  @override
  State<WhiteboardChatPage> createState() => _WhiteboardChatPageState();
}

class _WhiteboardChatPageState extends State<WhiteboardChatPage> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final text = _controller.text;
    if (text.trim().isEmpty) return;
    _controller.clear();
    await context.read<ChatProvider>().send(text);
    if (_scrollController.hasClients) {
      await _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 200),
        curve: Curves.easeOut,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatProvider>();

    return Container(
      color: AppColors.surface,
      child: Column(
        children: [
          Expanded(
            child: _MessageList(chat: chat, controller: _scrollController),
          ),
          if (chat.error != null)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Text(
                chat.error!,
                style: AppTextStyles.tileMeta.copyWith(color: AppColors.error),
              ),
            ),
          _Composer(
            controller: _controller,
            sending: chat.sending,
            onSend: _send,
          ),
        ],
      ),
    );
  }
}

/// Scrollable message history: loading spinner, empty state, or bubbles.
class _MessageList extends StatelessWidget {
  final ChatProvider chat;
  final ScrollController controller;

  const _MessageList({required this.chat, required this.controller});

  @override
  Widget build(BuildContext context) {
    if (chat.loading && chat.messages.isEmpty) {
      return const Center(child: CircularProgressIndicator());
    }
    if (chat.messages.isEmpty) {
      return Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.chat_outlined, size: 32, color: AppColors.muted),
            const SizedBox(height: 8),
            Text('No messages yet', style: AppTextStyles.tileMeta),
          ],
        ),
      );
    }
    return ListView.builder(
      controller: controller,
      padding: const EdgeInsets.all(16),
      itemCount: chat.messages.length,
      itemBuilder: (context, i) => _MessageBubble(message: chat.messages[i]),
    );
  }
}

/// One chat row: system notices are centred, messages are labelled bubbles.
class _MessageBubble extends StatelessWidget {
  final LiveChatMessage message;

  const _MessageBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    if (message.isSystem) {
      return Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Center(
          child: Text(
            message.text,
            textAlign: TextAlign.center,
            style: AppTextStyles.label11Bold.copyWith(color: AppColors.muted),
          ),
        ),
      );
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Text(
                message.authorName,
                style: AppTextStyles.label13Bold.copyWith(
                  color: AppColors.deepGreen,
                ),
              ),
              const SizedBox(width: 6),
              Text(
                DateFormat('h:mm a').format(message.sentAt),
                style: AppTextStyles.label11Bold.copyWith(
                  color: AppColors.muted,
                ),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(message.text, style: AppTextStyles.body14),
        ],
      ),
    );
  }
}

/// Text field + send button; disabled while a send is in flight.
class _Composer extends StatelessWidget {
  final TextEditingController controller;
  final bool sending;
  final VoidCallback onSend;

  const _Composer({
    required this.controller,
    required this.sending,
    required this.onSend,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: const BoxDecoration(
        color: AppColors.surface,
        border: Border(top: BorderSide(color: AppColors.line)),
      ),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: controller,
              enabled: !sending,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              style: AppTextStyles.body14.copyWith(color: AppColors.ink),
              decoration: InputDecoration(
                hintText: 'Message the class…',
                hintStyle: AppTextStyles.body14.copyWith(
                  color: AppColors.muted,
                ),
                filled: true,
                fillColor: AppColors.surfaceSoft,
                contentPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(999),
                  borderSide: const BorderSide(color: AppColors.line),
                ),
                enabledBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(999),
                  borderSide: const BorderSide(color: AppColors.line),
                ),
                focusedBorder: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(999),
                  borderSide: const BorderSide(color: AppColors.deepGreen),
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          IconButton(
            onPressed: sending ? null : onSend,
            icon: sending
                ? const SizedBox(
                    width: 18,
                    height: 18,
                    child: CircularProgressIndicator(strokeWidth: 2),
                  )
                : const Icon(Icons.send, color: AppColors.deepGreen),
            tooltip: 'Send',
          ),
        ],
      ),
    );
  }
}
