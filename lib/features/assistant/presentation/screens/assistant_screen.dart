import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:lucide_icons_flutter/lucide_icons.dart';

import '../../../../core/constants/app_colors.dart';
import '../../../../core/di/providers.dart';
import '../../../../core/network/ai_client.dart';
import '../../../../core/utils/id_generator.dart';
import '../../../analysis/presentation/providers/analysis_providers.dart';
import '../../domain/ai_chat.dart';
import '../providers/assistant_providers.dart';

class AssistantScreen extends ConsumerStatefulWidget {
  const AssistantScreen({super.key});

  @override
  ConsumerState<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends ConsumerState<AssistantScreen> {
  final _controller = TextEditingController();
  final _scrollController = ScrollController();
  bool _sending = false;

  @override
  void dispose() {
    _controller.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _send() async {
    final message = _controller.text.trim();
    if (message.isEmpty || _sending) return;

    final pet = ref.read(selectedPetProvider);
    final history =
        ref.read(aiChatHistoryProvider).valueOrNull ?? <AiChatEntry>[];
    final turns = history
        .expand(
          (entry) => <AiChatMessage>[
            AiChatMessage(role: 'user', content: entry.question),
            AiChatMessage(role: 'assistant', content: entry.response),
          ],
        )
        .toList();

    setState(() {
      _sending = true;
    });
    _controller.clear();

    try {
      final response = await ref
          .read(aiClientProvider)
          .chat(message: message, petName: pet?.name ?? '', history: turns);
      await ref
          .read(aiChatRepositoryProvider)
          .save(
            AiChatEntry(
              id: IdGenerator.newId(),
              userId: ref.read(activeAccountIdProvider),
              petId: pet?.id,
              question: message,
              response: response.answer,
              createdAt: DateTime.now(),
            ),
          );
    } catch (error) {
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('AI assistant unavailable: $error')),
      );
    } finally {
      if (mounted) {
        setState(() {
          _sending = false;
        });
      }
    }
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scrollController.hasClients) return;
      _scrollController.animateTo(
        _scrollController.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    ref.listen(aiChatHistoryProvider, (_, _) => _scrollToBottom());
    final history = ref.watch(aiChatHistoryProvider);
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: AppColors.darkCanvas,
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: const <Widget>[
            Icon(LucideIcons.botMessageSquare, color: AppColors.mint, size: 21),
            SizedBox(width: 10),
            Flexible(child: Text('AI Assistant')),
          ],
        ),
        actions: <Widget>[
          IconButton(
            tooltip: 'Clear chat',
            icon: const Icon(LucideIcons.trash2, size: 19),
            onPressed: () => ref.read(aiChatRepositoryProvider).clear(),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: <Widget>[
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.darkCard,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppColors.darkBorder),
                ),
                child: const Text(
                  'General pet-care guidance only. Ask a veterinarian for medical concerns.',
                  style: TextStyle(
                    color: AppColors.darkTextSecondary,
                    fontSize: 12,
                  ),
                ),
              ),
            ),
            Expanded(
              child: history.when(
                data: (entries) {
                  if (entries.isEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 32),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Container(
                              padding: const EdgeInsets.all(18),
                              decoration: BoxDecoration(
                                color: AppColors.darkCard,
                                shape: BoxShape.circle,
                                border: Border.all(color: AppColors.darkBorder),
                              ),
                              child: const Icon(
                                LucideIcons.sparkles,
                                color: AppColors.mint,
                                size: 30,
                              ),
                            ),
                            const SizedBox(height: 16),
                            Text(
                              'Ask Pettitude anything',
                              style: theme.textTheme.titleMedium?.copyWith(
                                color: AppColors.darkText,
                              ),
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'Ask about behavior, food or general care.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                color: AppColors.darkTextMuted,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  return ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 8,
                    ),
                    itemCount: entries.length,
                    itemBuilder: (context, index) {
                      final entry = entries[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: Column(
                          children: <Widget>[
                            _ChatBubble(
                              isUser: true,
                              text: entry.question,
                              maxWidth:
                                  MediaQuery.of(context).size.width * 0.78,
                            ),
                            const SizedBox(height: 8),
                            _ChatBubble(
                              isUser: false,
                              text: entry.response,
                              maxWidth:
                                  MediaQuery.of(context).size.width * 0.82,
                            ),
                          ],
                        ),
                      );
                    },
                  );
                },
                loading: () => const Center(
                  child: CircularProgressIndicator(color: AppColors.mint),
                ),
                error: (error, _) => Center(
                  child: Padding(
                    padding: const EdgeInsets.all(24),
                    child: Text(
                      'Could not load chat history: $error',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: AppColors.notification),
                    ),
                  ),
                ),
              ),
            ),
            if (_sending)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),
                child: LinearProgressIndicator(
                  minHeight: 2,
                  color: AppColors.mint,
                  backgroundColor: AppColors.darkCardAlt,
                ),
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 10, 16, 12),
              child: Row(
                children: <Widget>[
                  Expanded(
                    child: TextField(
                      controller: _controller,
                      minLines: 1,
                      maxLines: 3,
                      textInputAction: TextInputAction.send,
                      onSubmitted: (_) => _send(),
                      style: const TextStyle(color: AppColors.darkText),
                      decoration: InputDecoration(
                        hintText: 'Ask about your pet…',
                        hintStyle: const TextStyle(
                          color: AppColors.darkTextMuted,
                        ),
                        filled: true,
                        fillColor: AppColors.darkCard,
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.darkBorder,
                          ),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.darkBorder,
                          ),
                        ),
                        focusedBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(16),
                          borderSide: const BorderSide(
                            color: AppColors.mint,
                            width: 1.5,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  SizedBox(
                    height: 48,
                    width: 48,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        backgroundColor: AppColors.mint,
                        foregroundColor: AppColors.darkCanvas,
                        padding: EdgeInsets.zero,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(16),
                        ),
                      ),
                      onPressed: _sending ? null : _send,
                      child: _sending
                          ? const SizedBox(
                              height: 18,
                              width: 18,
                              child: CircularProgressIndicator(
                                strokeWidth: 2,
                                color: AppColors.darkCanvas,
                              ),
                            )
                          : const Icon(LucideIcons.sendHorizontal, size: 20),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  const _ChatBubble({
    required this.isUser,
    required this.text,
    required this.maxWidth,
  });

  final bool isUser;
  final String text;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: isUser ? Alignment.centerRight : Alignment.centerLeft,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: isUser ? AppColors.mint : AppColors.darkCardAlt,
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(16),
              topRight: const Radius.circular(16),
              bottomLeft: Radius.circular(isUser ? 16 : 4),
              bottomRight: Radius.circular(isUser ? 4 : 16),
            ),
            border: isUser ? null : Border.all(color: AppColors.darkBorder),
          ),
          child: Text(
            text,
            style: TextStyle(
              color: isUser ? AppColors.darkCanvas : AppColors.darkText,
              fontSize: 14,
              height: 1.4,
            ),
          ),
        ),
      ),
    );
  }
}
