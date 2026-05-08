import 'dart:ui';


import '../../../core/app_export.dart';

class _ChatMessage {
  final String text;
  final bool isUser;
  final String time;

  const _ChatMessage({
    required this.text,
    required this.isUser,
    required this.time,
  });
}

class ChatPanelWidget extends StatefulWidget {
  final VoidCallback? onClose;

  const ChatPanelWidget({super.key, required this.onClose});

  @override
  State<ChatPanelWidget> createState() => _ChatPanelWidgetState();
}

class _ChatPanelWidgetState extends State<ChatPanelWidget> {
  // TODO: Replace with Riverpod for production
  final TextEditingController _messageController = TextEditingController();
  final ScrollController _scrollController = ScrollController();

  final List<_ChatMessage> _messages = const [
    _ChatMessage(
      text:
          'Hello! I\'m Dr. Priya, your AI doctor. I\'ve reviewed your recent health assessment. How can I help you today?',
      isUser: false,
      time: '14:08',
    ),
    _ChatMessage(
      text:
          'Hi Doctor, I\'ve been having headaches and feeling tired for the past 3 days.',
      isUser: true,
      time: '14:09',
    ),
    _ChatMessage(
      text:
          'I understand. Based on your assessment showing mild risk for tension headache, let me ask a few questions. Are the headaches worse in the morning or evening?',
      isUser: false,
      time: '14:09',
    ),
    _ChatMessage(
      text: 'Mostly in the evenings, especially after screen time.',
      isUser: true,
      time: '14:10',
    ),
    _ChatMessage(
      text:
          'That\'s a classic pattern for screen-related tension headaches. I\'d recommend the 20-20-20 rule and ensuring proper hydration. Are you drinking enough water daily?',
      isUser: false,
      time: '14:10',
    ),
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return ClipRRect(
      borderRadius: isTablet
          ? BorderRadius.zero
          : const BorderRadius.vertical(top: Radius.circular(28)),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: isTablet ? double.infinity : 480,
          decoration: BoxDecoration(
            color: AppTheme.surfaceDark.withAlpha(230),
            borderRadius: isTablet
                ? BorderRadius.zero
                : const BorderRadius.vertical(top: Radius.circular(28)),
            border: isTablet
                ? null
                : const Border(
                    top: BorderSide(color: Color(0xFF2A2F45), width: 1),
                  ),
          ),
          child: Column(
            children: [
              _buildPanelHeader(isTablet),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  itemCount: _messages.length,
                  itemBuilder: (context, index) {
                    return _ChatBubble(message: _messages[index]);
                  },
                ),
              ),
              _buildInputBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildPanelHeader(bool isTablet) {
    return Container(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 12),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFF2A2F45), width: 1)),
      ),
      child: Row(
        children: [
          if (!isTablet)
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: const Color(0xFF3A3F5C),
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            )
          else ...[
            const CustomIconWidget(
              iconName: 'chat',
              color: AppTheme.primary,
              size: 20,
            ),
            const SizedBox(width: 10),
            const Text(
              'Consultation Chat',
              style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
          const Spacer(),
          if (widget.onClose != null)
            GestureDetector(
              onTap: widget.onClose,
              child: Container(
                width: 32,
                height: 32,
                decoration: BoxDecoration(
                  color: AppTheme.surfaceVariantDark,
                  shape: BoxShape.circle,
                ),
                child: const Center(
                  child: CustomIconWidget(
                    iconName: 'close',
                    color: AppTheme.textMuted,
                    size: 16,
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 20),
      decoration: const BoxDecoration(
        border: Border(top: BorderSide(color: Color(0xFF2A2F45), width: 1)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariantDark,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: const Color(0xFF3A3F5C), width: 1),
              ),
              child: Row(
                children: [
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: _messageController,
                      style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 14,
                      ),
                      decoration: const InputDecoration(
                        hintText: 'Type a message...',
                        hintStyle: TextStyle(
                          color: AppTheme.textMuted,
                          fontSize: 14,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        contentPadding: EdgeInsets.symmetric(vertical: 12),
                        filled: false,
                      ),
                    ),
                  ),
                  GestureDetector(
                    onTap: () {},
                    child: Padding(
                      padding: const EdgeInsets.all(8),
                      child: Container(
                        width: 32,
                        height: 32,
                        decoration: BoxDecoration(
                          color: AppTheme.surfaceVariantDark,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: CustomIconWidget(
                            iconName: 'attach_file',
                            color: AppTheme.textMuted,
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          GestureDetector(
            onTap: () {
              // TODO: Send message to AI API
            },
            child: Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                shape: BoxShape.circle,
                boxShadow: [AppTheme.glowShadow],
              ),
              child: const Center(
                child: CustomIconWidget(
                  iconName: 'send',
                  color: Colors.white,
                  size: 20,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ChatBubble extends StatelessWidget {
  final _ChatMessage message;

  const _ChatBubble({required this.message});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Row(
        mainAxisAlignment: message.isUser
            ? MainAxisAlignment.end
            : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!message.isUser) ...[
            Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(
                gradient: AppTheme.primaryGradient,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: CustomIconWidget(
                  iconName: 'medical_services',
                  color: Colors.white,
                  size: 14,
                ),
              ),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: message.isUser
                  ? CrossAxisAlignment.end
                  : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 14,
                    vertical: 10,
                  ),
                  decoration: BoxDecoration(
                    color: message.isUser
                        ? AppTheme.primary
                        : AppTheme.surfaceVariantDark,
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(message.isUser ? 18 : 4),
                      bottomRight: Radius.circular(message.isUser ? 4 : 18),
                    ),
                    border: message.isUser
                        ? null
                        : Border.all(color: const Color(0xFF3A3F5C), width: 1),
                  ),
                  child: Text(
                    message.text,
                    style: TextStyle(
                      color: message.isUser
                          ? Colors.white
                          : AppTheme.textPrimary,
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  message.time,
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 10,
                  ),
                ),
              ],
            ),
          ),
          if (message.isUser) const SizedBox(width: 8),
        ],
      ),
    );
  }
}
