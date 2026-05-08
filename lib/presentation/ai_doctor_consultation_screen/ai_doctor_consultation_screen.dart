import 'package:flutter/services.dart';

import '../../core/app_export.dart';
import './widgets/call_controls_widget.dart';
import './widgets/chat_panel_widget.dart';
import './widgets/doctor_info_strip_widget.dart';
import './widgets/language_selector_widget.dart';
import './widgets/video_feed_widget.dart';

class AiDoctorConsultationScreen extends StatefulWidget {
  const AiDoctorConsultationScreen({super.key});

  @override
  State<AiDoctorConsultationScreen> createState() =>
      _AiDoctorConsultationScreenState();
}

class _AiDoctorConsultationScreenState extends State<AiDoctorConsultationScreen>
    with SingleTickerProviderStateMixin {
  // TODO: Replace with Riverpod for production
  bool _isMicOn = true;
  bool _isCameraOn = true;
  bool _isSpeakerOn = true;
  bool _isChatOpen = false;
  String _selectedLanguage = 'English';

  late AnimationController _chatPanelController;
  late Animation<Offset> _chatSlideAnimation;
  late Animation<double> _chatFadeAnimation;

  @override
  void initState() {
    super.initState();
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.immersiveSticky);

    _chatPanelController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
    );
    _chatSlideAnimation =
        Tween<Offset>(begin: const Offset(0, 1), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _chatPanelController,
            curve: Curves.easeOutCubic,
          ),
        );
    _chatFadeAnimation = CurvedAnimation(
      parent: _chatPanelController,
      curve: Curves.easeOut,
    );
  }

  @override
  void dispose() {
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    _chatPanelController.dispose();
    super.dispose();
  }

  void _toggleChat() {
    setState(() => _isChatOpen = !_isChatOpen);
    if (_isChatOpen) {
      _chatPanelController.forward();
    } else {
      _chatPanelController.reverse();
    }
  }

  void _endCall() {
    Navigator.pop(context);
  }

  @override
  Widget build(BuildContext context) {
    final isTablet = MediaQuery.of(context).size.width >= 600;

    return Scaffold(
      backgroundColor: Colors.black,
      body: isTablet ? _buildTabletLayout() : _buildPhoneLayout(),
    );
  }

  Widget _buildPhoneLayout() {
    return Stack(
      children: [
        // Full-screen doctor video feed
        VideoFeedWidget(isCameraOn: _isCameraOn),

        // Top gradient overlay for controls visibility
        Positioned(
          top: 0,
          left: 0,
          right: 0,
          height: 160,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [Colors.black54, Colors.transparent],
              ),
            ),
          ),
        ),

        // Bottom gradient overlay
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          height: 280,
          child: Container(
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.bottomCenter,
                end: Alignment.topCenter,
                colors: [Colors.black87, Colors.transparent],
              ),
            ),
          ),
        ),

        // Back button top-left
        SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _buildTopButton(
                  iconName: 'arrow_back',
                  onTap: () => Navigator.pop(context),
                ),
                // Language selector row
                LanguageSelectorWidget(
                  selectedLanguage: _selectedLanguage,
                  onLanguageChanged: (lang) =>
                      setState(() => _selectedLanguage = lang),
                ),
              ],
            ),
          ),
        ),

        // Self-view PiP — top right
        SafeArea(
          child: Align(
            alignment: Alignment.topRight,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(0, 70, 16, 0),
              child: _SelfViewPiP(isCameraOn: _isCameraOn),
            ),
          ),
        ),

        // Bottom controls: info strip + call buttons
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  CallControlsWidget(
                    isMicOn: _isMicOn,
                    isCameraOn: _isCameraOn,
                    isSpeakerOn: _isSpeakerOn,
                    onToggleMic: () => setState(() => _isMicOn = !_isMicOn),
                    onToggleCamera: () =>
                        setState(() => _isCameraOn = !_isCameraOn),
                    onToggleSpeaker: () =>
                        setState(() => _isSpeakerOn = !_isSpeakerOn),
                    onFlipCamera: () {},
                    onEndCall: _endCall,
                    onOpenChat: _toggleChat,
                  ),
                  const SizedBox(height: 12),
                  DoctorInfoStripWidget(),
                ],
              ),
            ),
          ),
        ),

        // Chat panel slide-up overlay
        if (_isChatOpen)
          GestureDetector(
            onTap: _toggleChat,
            child: Container(color: Colors.black54),
          ),
        SlideTransition(
          position: _chatSlideAnimation,
          child: FadeTransition(
            opacity: _chatFadeAnimation,
            child: Align(
              alignment: Alignment.bottomCenter,
              child: ChatPanelWidget(onClose: _toggleChat),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildTabletLayout() {
    return Row(
      children: [
        // Video — 60% width
        Expanded(
          flex: 6,
          child: Stack(
            children: [
              VideoFeedWidget(isCameraOn: _isCameraOn),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: 160,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.black54, Colors.transparent],
                    ),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                height: 200,
                child: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [Colors.black87, Colors.transparent],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildTopButton(
                        iconName: 'arrow_back',
                        onTap: () => Navigator.pop(context),
                      ),
                      const SizedBox(width: 12),
                      LanguageSelectorWidget(
                        selectedLanguage: _selectedLanguage,
                        onLanguageChanged: (lang) =>
                            setState(() => _selectedLanguage = lang),
                      ),
                    ],
                  ),
                ),
              ),
              SafeArea(
                child: Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(0, 70, 16, 0),
                    child: _SelfViewPiP(isCameraOn: _isCameraOn),
                  ),
                ),
              ),
              Positioned(
                bottom: 0,
                left: 0,
                right: 0,
                child: SafeArea(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        CallControlsWidget(
                          isMicOn: _isMicOn,
                          isCameraOn: _isCameraOn,
                          isSpeakerOn: _isSpeakerOn,
                          onToggleMic: () =>
                              setState(() => _isMicOn = !_isMicOn),
                          onToggleCamera: () =>
                              setState(() => _isCameraOn = !_isCameraOn),
                          onToggleSpeaker: () =>
                              setState(() => _isSpeakerOn = !_isSpeakerOn),
                          onFlipCamera: () {},
                          onEndCall: _endCall,
                          onOpenChat: _toggleChat,
                        ),
                        const SizedBox(height: 12),
                        DoctorInfoStripWidget(),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        // Chat panel — 40% width always visible on tablet
        Expanded(flex: 4, child: ChatPanelWidget(onClose: null)),
      ],
    );
  }

  Widget _buildTopButton({
    required String iconName,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white.withAlpha(30),
          shape: BoxShape.circle,
          border: Border.all(color: Colors.white.withAlpha(60), width: 1),
        ),
        child: Center(
          child: CustomIconWidget(
            iconName: iconName,
            color: Colors.white,
            size: 20,
          ),
        ),
      ),
    );
  }
}

class _SelfViewPiP extends StatelessWidget {
  final bool isCameraOn;

  const _SelfViewPiP({required this.isCameraOn});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 90,
      height: 120,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: Colors.white.withAlpha(120), width: 2),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(80),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(14),
        child: isCameraOn
            ? CustomImageWidget(
                imageUrl:
                    'https://images.pexels.com/photos/1239291/pexels-photo-1239291.jpeg?auto=compress&cs=tinysrgb&w=200',
                width: 90,
                height: 120,
                fit: BoxFit.cover,
                semanticLabel:
                    'Young woman with brown hair waving during video call, self-view thumbnail',
              )
            : Container(
                color: AppTheme.surfaceVariantDark,
                child: const Center(
                  child: Icon(
                    Icons.videocam_off_rounded,
                    color: AppTheme.textMuted,
                    size: 28,
                  ),
                ),
              ),
      ),
    );
  }
}
