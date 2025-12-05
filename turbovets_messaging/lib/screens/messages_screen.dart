import 'dart:math';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../main.dart';
import '../models/message.dart';
import '../services/message_service.dart';
import '../services/theme_service.dart';
import '../widgets/chat_bubble.dart';
import '../widgets/message_input.dart';

class MessagesScreen extends StatefulWidget {
  const MessagesScreen({super.key});

  static int unreadCount = 0;
  static void Function()? onUnreadChanged;

  @override
  State<MessagesScreen> createState() => _MessagesScreenState();
}

class _MessagesScreenState extends State<MessagesScreen>
    with WidgetsBindingObserver {
  List<Message> _messages = [];
  final ScrollController _scrollController = ScrollController();
  final Random _random = Random();
  bool _isInForeground = true;

  final List<String> _responses = [
    "Hello! How can I help you?",
    "Sure, let me take a look.",
    "Thanks for reaching out!",
    "I understand. Let me check that for you.",
    "Got it! Is there anything else?",
    "I'll get back to you shortly! 📱",
    "That's a great question! 🤔",
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _loadMessages();

    // Klavye açıldığında scroll yap
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final mediaQuery = MediaQueryData.fromView(
        WidgetsBinding.instance.platformDispatcher.views.first,
      );
      var previousViewInsets = mediaQuery.viewInsets.bottom;

      WidgetsBinding.instance.addPersistentFrameCallback((_) {
        if (!mounted) return;
        final currentViewInsets = MediaQuery.of(context).viewInsets.bottom;

        // Klavye açıldıysa (viewInsets arttıysa)
        if (currentViewInsets > previousViewInsets && currentViewInsets > 0) {
          _scrollToBottom();
        }
        previousViewInsets = currentViewInsets;
      });
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    setState(() {
      _isInForeground = state == AppLifecycleState.resumed;
      if (_isInForeground) {
        MessagesScreen.unreadCount = 0;
      }
    });
  }

  void _loadMessages() {
    setState(() {
      _messages = MessageService.getMessages();
    });
    _scrollToBottom();
  }

  void _addMessage(Message message) {
    MessageService.addMessage(message);
    setState(() {
      _messages = MessageService.getMessages();
    });
    _scrollToBottom();
  }

  void _scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  void _handleSendMessage(String text, {String? imageUrl}) async {
    if (text.isEmpty && imageUrl == null) return;

    final imageBase64 = await Message.fileToBase64(imageUrl);

    _addMessage(
      Message(
        text: text,
        sender: MessageSender.user,
        timestamp: DateTime.now(),
        imageBase64: imageBase64,
      ),
    );

    Future.delayed(const Duration(seconds: 1), () {
      final response = Message(
        text: _responses[_random.nextInt(_responses.length)],
        sender: MessageSender.agent,
        timestamp: DateTime.now(),
      );
      _addMessage(response);

      if (!_isInForeground) {
        MessagesScreen.unreadCount++;
        MessagesScreen.onUnreadChanged?.call();
      }
    });
  }

  void _clearMessages() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        title: const Text(
          'Clear Messages',
          style: TextStyle(fontWeight: FontWeight.w600),
        ),
        content: const Text('All messages will be deleted. Are you sure?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            style: TextButton.styleFrom(
              foregroundColor: Theme.of(context).colorScheme.onSurface,
            ),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              MessageService.clearMessages();
              _loadMessages();
              Navigator.pop(context);
            },
            style: FilledButton.styleFrom(
              backgroundColor: Theme.of(context).colorScheme.error,
              foregroundColor: Theme.of(context).colorScheme.onError,
            ),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  void _toggleTheme() {
    final isDark = ThemeService.isDarkMode(context);
    final newMode = isDark ? ThemeMode.light : ThemeMode.dark;
    MyApp.setThemeMode(context, newMode);
  }

  String _formatDateHeader(DateTime date) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final yesterday = today.subtract(const Duration(days: 1));
    final messageDate = DateTime(date.year, date.month, date.day);

    if (messageDate == today) {
      return 'Today';
    } else if (messageDate == yesterday) {
      return 'Yesterday';
    } else {
      return DateFormat('d MMMM yyyy').format(date);
    }
  }

  bool _isSameDay(DateTime a, DateTime b) {
    return a.year == b.year && a.month == b.month && a.day == b.day;
  }

  Widget _buildDateSeparator(String dateText) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      margin: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          Expanded(
            child: Divider(color: colorScheme.outlineVariant, thickness: 1),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Text(
                dateText,
                style: TextStyle(
                  color: colorScheme.onSurfaceVariant,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.5,
                ),
              ),
            ),
          ),
          Expanded(
            child: Divider(color: colorScheme.outlineVariant, thickness: 1),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return GestureDetector(
      onTap: () {
        // Klavyeyi kapat
        FocusScope.of(context).unfocus();
      },
      child: Scaffold(
        resizeToAvoidBottomInset: true,
        appBar: AppBar(
          toolbarHeight: 70,
          automaticallyImplyLeading: false,
          title: Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  borderRadius: BorderRadius.circular(12),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 8,
                      offset: const Offset(0, 2),
                    ),
                  ],
                ),
                child: Image.asset(
                  'assets/logo.png',
                  height: 32,
                  width: 32,
                  fit: BoxFit.contain,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                'Messages',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  letterSpacing: -0.5,
                ),
              ),
            ],
          ),
          backgroundColor: Theme.of(context).scaffoldBackgroundColor,
          foregroundColor: Theme.of(context).colorScheme.onSurface,
          actions: [
            // Dark mode toggle
            Container(
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: Icon(
                  isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
                  size: 22,
                ),
                onPressed: _toggleTheme,
                tooltip: isDark ? 'Light Mode' : 'Dark Mode',
              ),
            ),
            // Clear messages
            Container(
              margin: const EdgeInsets.only(right: 4),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(Icons.delete_outline_rounded, size: 22),
                onPressed: _clearMessages,
                tooltip: 'Clear Messages',
              ),
            ),
            // Dashboard
            Container(
              margin: const EdgeInsets.only(right: 12),
              decoration: BoxDecoration(
                color: Theme.of(context).colorScheme.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(12),
              ),
              child: IconButton(
                icon: const Icon(Icons.dashboard_rounded, size: 22),
                onPressed: () => Navigator.pushNamed(context, '/dashboard'),
                tooltip: 'Dashboard',
              ),
            ),
          ],
        ),
        body: Column(
          children: [
            Expanded(
              child: _messages.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            padding: const EdgeInsets.all(24),
                            decoration: BoxDecoration(
                              color: Theme.of(
                                context,
                              ).colorScheme.surfaceContainerHighest,
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              Icons.chat_bubble_outline_rounded,
                              size: 64,
                              color: Theme.of(context).colorScheme.primary,
                            ),
                          ),
                          const SizedBox(height: 24),
                          Text(
                            'No messages yet',
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.onSurface,
                              fontSize: 20,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Send a message to start!',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Theme.of(
                                context,
                              ).colorScheme.onSurfaceVariant,
                              fontSize: 16,
                            ),
                          ),
                        ],
                      ),
                    )
                  : ListView.builder(
                      controller: _scrollController,
                      padding: const EdgeInsets.symmetric(vertical: 8),
                      itemCount: _messages.length,
                      itemBuilder: (context, index) {
                        final message = _messages[index];
                        final showDateHeader =
                            index == 0 ||
                            !_isSameDay(
                              _messages[index - 1].timestamp,
                              message.timestamp,
                            );

                        return Column(
                          children: [
                            if (showDateHeader)
                              _buildDateSeparator(
                                _formatDateHeader(message.timestamp),
                              ),
                            ChatBubble(message: message),
                          ],
                        );
                      },
                    ),
            ),
            MessageInput(onSend: _handleSendMessage),
          ],
        ),
      ),
    );
  }
}
