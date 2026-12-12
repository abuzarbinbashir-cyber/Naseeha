import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:provider/provider.dart';

import '../config/routes.dart';
import '../l10n/app_localizations.dart';
import '../models/chat_message_model.dart';
import '../providers/chat_provider.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/geometric_motif.dart';
import '../widgets/localized_copy.dart';
import '../widgets/safety_banner.dart';

class ChatScreen extends StatefulWidget {
  const ChatScreen({super.key});

  @override
  State<ChatScreen> createState() => _ChatScreenState();
}

class _ChatScreenState extends State<ChatScreen> {
  final _controller = TextEditingController();
  final _scroll = ScrollController();
  int _lastCount = 0;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) context.read<ChatProvider>().load();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    _scroll.dispose();
    super.dispose();
  }

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!_scroll.hasClients) return;
      _scroll.animateTo(
        _scroll.position.maxScrollExtent,
        duration: const Duration(milliseconds: 250),
        curve: Curves.easeOut,
      );
    });
  }

  String _errorText(String code) {
    switch (code) {
      case 'rate_limited':
        return localizedCopy(
          context,
          'You have sent many messages. Please try again a little later.',
          'آپ نے بہت زیادہ پیغامات بھیجے ہیں۔ تھوڑی دیر بعد دوبارہ کوشش کریں۔',
        );
      case 'too_long':
        return localizedCopy(
          context,
          'This message is too long. Please shorten it.',
          'پیغام بہت لمبا ہے۔ براہِ کرم مختصر کریں۔',
        );
      case 'network':
        return localizedCopy(
          context,
          'Could not connect. Please check your internet and try again.',
          'رابطہ نہیں ہو سکا۔ اپنا انٹرنیٹ دیکھیں اور دوبارہ کوشش کریں۔',
        );
      default:
        return localizedCopy(
          context,
          'Naseeha AI is not available right now. Please try again soon.',
          'نصیحت اے آئی ابھی دستیاب نہیں۔ کچھ دیر بعد دوبارہ کوشش کریں۔',
        );
    }
  }

  Future<void> _send([String? preset]) async {
    final chat = context.read<ChatProvider>();
    final text = (preset ?? _controller.text).trim();
    if (text.isEmpty || chat.isSending) return;
    final languageCode = Localizations.localeOf(context).languageCode;
    if (preset == null) _controller.clear();

    final error = await chat.send(text, languageCode);
    if (!mounted || error == null) return;

    if (preset == null && _controller.text.isEmpty) {
      _controller.text = text;
      _controller.selection = TextSelection.collapsed(offset: text.length);
    }
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(_errorText(error))));
  }

  Future<void> _showHistory() async {
    await context.read<ChatProvider>().refreshSessions();
    if (!mounted) return;
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      builder: (_) => const _HistorySheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = AppLocalizations.of(context)!;
    final chat = context.watch<ChatProvider>();

    final count = chat.messages.length + (chat.isSending ? 1 : 0);
    if (count != _lastCount) {
      _lastCount = count;
      _scrollToEnd();
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(strings.chat),
        actions: [
          IconButton(
            tooltip: localizedCopy(context, 'Past chats', 'پچھلی گفتگو'),
            onPressed: _showHistory,
            icon: const Icon(Icons.history),
          ),
          IconButton(
            tooltip: localizedCopy(context, 'New chat', 'نئی گفتگو'),
            onPressed: chat.isSending ? null : chat.startNewChat,
            icon: const Icon(Icons.add_comment_outlined),
          ),
          IconButton(
            tooltip: strings.home,
            onPressed: () => context.go(Routes.home),
            icon: const Icon(Icons.home_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: chat.isLoading && chat.messages.isEmpty
                  ? const Center(child: CircularProgressIndicator())
                  : chat.messages.isEmpty
                  ? _Welcome(onPick: _send)
                  : ListView.builder(
                      controller: _scroll,
                      padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                      itemCount: chat.messages.length + (chat.isSending ? 1 : 0),
                      itemBuilder: (context, index) {
                        if (index >= chat.messages.length) {
                          return const TypingIndicator();
                        }
                        final message = chat.messages[index];
                        return ChatBubble(
                          text: message.text,
                          isUser: message.isUser,
                        );
                      },
                    ),
            ),
            if (chat.safetyActive)
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 8),
                child: SafetyBanner(
                  message: localizedCopy(
                    context,
                    'If you or someone else is in danger, get help now.',
                    'اگر آپ یا کوئی اور خطرے میں ہے تو ابھی مدد حاصل کریں۔',
                  ),
                  onTap: () => context.push(Routes.emergency),
                ),
              ),
            _InputBar(
              controller: _controller,
              sending: chat.isSending,
              onSend: _send,
            ),
          ],
        ),
      ),
    );
  }
}

class _Welcome extends StatelessWidget {
  const _Welcome({required this.onPick});

  final void Function(String) onPick;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final suggestions = [
      localizedCopy(
        context,
        'How can we communicate better after marriage?',
        'شادی کے بعد ہم بہتر گفتگو کیسے کریں؟',
      ),
      localizedCopy(
        context,
        'How do I set respectful boundaries with in-laws?',
        'سسرال کے ساتھ احترام کے ساتھ حدود کیسے طے کروں؟',
      ),
      localizedCopy(
        context,
        'What should I think about before nikah?',
        'نکاح سے پہلے مجھے کن باتوں پر غور کرنا چاہیے؟',
      ),
      localizedCopy(
        context,
        'How can we handle money disagreements calmly?',
        'مالی اختلافات کو پُرسکون انداز میں کیسے سنبھالیں؟',
      ),
    ];
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 12),
      children: [
        const Center(child: GeometricMotif(size: 96)),
        const SizedBox(height: 8),
        Text(
          localizedCopy(
            context,
            'Assalamu alaikum. I am Naseeha AI.',
            'السلام علیکم۔ میں نصیحت اے آئی ہوں۔',
          ),
          textAlign: TextAlign.center,
          style: theme.textTheme.titleLarge,
        ),
        const SizedBox(height: 10),
        Text(
          localizedCopy(
            context,
            'Ask me about marriage, family life, parenting and communication. I give general guidance, not rulings. Please do not share names or private details.',
            'شادی، خاندانی زندگی، تربیت اور گفتگو کے بارے میں پوچھیں۔ میں عمومی رہنمائی دیتی ہوں، فتویٰ نہیں۔ براہِ کرم نام یا نجی تفصیلات نہ بتائیں۔',
          ),
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(height: 1.6),
        ),
        const SizedBox(height: 24),
        for (final suggestion in suggestions) ...[
          Card(
            clipBehavior: Clip.antiAlias,
            child: InkWell(
              onTap: () => onPick(suggestion),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    Icon(
                      Icons.chat_bubble_outline,
                      color: theme.colorScheme.primary,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        suggestion,
                        style: theme.textTheme.bodyLarge?.copyWith(height: 1.5),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.sending,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool sending;
  final Future<void> Function([String? preset]) onSend;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border(top: BorderSide(color: theme.dividerTheme.color ?? Colors.black12)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                child: TextField(
                  controller: controller,
                  minLines: 1,
                  maxLines: 4,
                  maxLength: 1000,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: InputDecoration(
                    hintText: localizedCopy(
                      context,
                      'Write your question…',
                      'اپنا سوال لکھیں…',
                    ),
                    counterText: '',
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 12,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(26),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ValueListenableBuilder<TextEditingValue>(
                valueListenable: controller,
                builder: (context, value, _) {
                  final canSend = value.text.trim().isNotEmpty && !sending;
                  return IconButton.filled(
                    tooltip: localizedCopy(context, 'Send', 'بھیجیں'),
                    onPressed: canSend ? () => onSend() : null,
                    icon: const Icon(Icons.send),
                  );
                },
              ),
            ],
          ),
          const SizedBox(height: 4),
          Text(
            localizedCopy(
              context,
              'AI can make mistakes. For serious matters, ask a qualified scholar or professional.',
              'اے آئی سے غلطی ہو سکتی ہے۔ سنجیدہ معاملات میں مستند عالم یا ماہر سے پوچھیں۔',
            ),
            textAlign: TextAlign.center,
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _HistorySheet extends StatelessWidget {
  const _HistorySheet();

  Future<void> _confirmDelete(
    BuildContext context,
    ChatProvider chat,
    ChatSessionSummary session,
  ) async {
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(
          localizedCopy(dialogContext, 'Delete this chat?', 'یہ گفتگو حذف کریں؟'),
        ),
        content: Text(
          localizedCopy(
            dialogContext,
            'This chat will be removed from your account.',
            'یہ گفتگو آپ کے اکاؤنٹ سے ہٹا دی جائے گی۔',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(false),
            child: Text(AppLocalizations.of(dialogContext)!.back),
          ),
          FilledButton(
            onPressed: () => Navigator.of(dialogContext).pop(true),
            child: Text(localizedCopy(dialogContext, 'Delete', 'حذف کریں')),
          ),
        ],
      ),
    );
    if (confirmed != true) return;
    final ok = await chat.deleteSession(session.id);
    if (!ok && context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(AppLocalizations.of(context)!.somethingWentWrong),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final chat = context.watch<ChatProvider>();
    final sessions = chat.sessions;
    return SafeArea(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxHeight: MediaQuery.sizeOf(context).height * 0.7,
        ),
        child: sessions.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(32),
                child: Text(
                  localizedCopy(
                    context,
                    'No past chats yet.',
                    'ابھی کوئی پچھلی گفتگو نہیں۔',
                  ),
                  textAlign: TextAlign.center,
                ),
              )
            : ListView.builder(
                shrinkWrap: true,
                itemCount: sessions.length,
                itemBuilder: (context, index) {
                  final session = sessions[index];
                  return ListTile(
                    selected: session.id == chat.sessionId,
                    leading: const Icon(Icons.chat_bubble_outline),
                    title: Text(
                      session.title.isEmpty
                          ? localizedCopy(context, 'Chat', 'گفتگو')
                          : session.title,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      DateFormat('d MMM yyyy').format(session.createdAt),
                    ),
                    trailing: IconButton(
                      tooltip: localizedCopy(context, 'Delete', 'حذف کریں'),
                      icon: const Icon(Icons.delete_outline),
                      onPressed: () => _confirmDelete(context, chat, session),
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      chat.openSession(session.id);
                    },
                  );
                },
              ),
      ),
    );
  }
}