import 'dart:ui';


import '../../../core/app_export.dart';

class CallControlsWidget extends StatelessWidget {
  final bool isMicOn;
  final bool isCameraOn;
  final bool isSpeakerOn;
  final VoidCallback onToggleMic;
  final VoidCallback onToggleCamera;
  final VoidCallback onToggleSpeaker;
  final VoidCallback onFlipCamera;
  final VoidCallback onEndCall;
  final VoidCallback onOpenChat;

  const CallControlsWidget({
    super.key,
    required this.isMicOn,
    required this.isCameraOn,
    required this.isSpeakerOn,
    required this.onToggleMic,
    required this.onToggleCamera,
    required this.onToggleSpeaker,
    required this.onFlipCamera,
    required this.onEndCall,
    required this.onOpenChat,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(999),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
          decoration: BoxDecoration(
            color: Colors.white.withAlpha(15),
            borderRadius: BorderRadius.circular(999),
            border: Border.all(color: Colors.white.withAlpha(30), width: 1),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              // Flip camera
              _ControlButton(
                iconName: 'flip_camera_ios',
                label: 'Flip',
                onTap: onFlipCamera,
                isActive: true,
                activeColor: Colors.white,
                backgroundColor: Colors.white.withAlpha(25),
              ),
              // Camera toggle
              _ControlButton(
                iconName: isCameraOn ? 'videocam' : 'videocam_off',
                label: isCameraOn ? 'Camera' : 'Off',
                onTap: onToggleCamera,
                isActive: isCameraOn,
                activeColor: Colors.white,
                backgroundColor: isCameraOn
                    ? Colors.white.withAlpha(25)
                    : Colors.white.withAlpha(50),
              ),
              // End call — red, center, larger
              _ControlButton(
                iconName: 'call_end',
                label: 'End',
                onTap: onEndCall,
                isActive: true,
                activeColor: Colors.white,
                backgroundColor: AppTheme.errorColor,
                size: 56,
              ),
              // Speaker
              _ControlButton(
                iconName: 'volume_up',
                label: isSpeakerOn ? 'Speaker' : 'Off',
                onTap: onToggleSpeaker,
                isActive: isSpeakerOn,
                activeColor: Colors.white,
                backgroundColor: isSpeakerOn
                    ? Colors.white.withAlpha(25)
                    : Colors.white.withAlpha(50),
              ),
              // Mic toggle
              _ControlButton(
                iconName: isMicOn ? 'mic' : 'mic_off',
                label: isMicOn ? 'Mic' : 'Muted',
                onTap: onToggleMic,
                isActive: isMicOn,
                activeColor: Colors.white,
                backgroundColor: isMicOn
                    ? Colors.white.withAlpha(25)
                    : Colors.white.withAlpha(50),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ControlButton extends StatefulWidget {
  final String iconName;
  final String label;
  final VoidCallback onTap;
  final bool isActive;
  final Color activeColor;
  final Color backgroundColor;
  final double size;

  const _ControlButton({
    required this.iconName,
    required this.label,
    required this.onTap,
    required this.isActive,
    required this.activeColor,
    required this.backgroundColor,
    this.size = 46,
  });

  @override
  State<_ControlButton> createState() => _ControlButtonState();
}

class _ControlButtonState extends State<_ControlButton>
    with SingleTickerProviderStateMixin {
  late AnimationController _pressController;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();
    _pressController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 100),
    );
    _scaleAnimation = Tween<double>(
      begin: 1.0,
      end: 0.88,
    ).animate(CurvedAnimation(parent: _pressController, curve: Curves.easeOut));
  }

  @override
  void dispose() {
    _pressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => _pressController.forward(),
      onTapUp: (_) {
        _pressController.reverse();
        widget.onTap();
      },
      onTapCancel: () => _pressController.reverse(),
      child: AnimatedBuilder(
        animation: _scaleAnimation,
        builder: (_, child) {
          return Transform.scale(scale: _scaleAnimation.value, child: child);
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              width: widget.size,
              height: widget.size,
              decoration: BoxDecoration(
                color: widget.backgroundColor,
                shape: BoxShape.circle,
                boxShadow: widget.backgroundColor == AppTheme.errorColor
                    ? [
                        BoxShadow(
                          color: AppTheme.errorColor.withAlpha(80),
                          blurRadius: 16,
                          spreadRadius: 2,
                        ),
                      ]
                    : null,
              ),
              child: Center(
                child: CustomIconWidget(
                  iconName: widget.iconName,
                  color: widget.activeColor,
                  size: widget.size * 0.44,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              widget.label,
              style: TextStyle(
                color: Colors.white.withAlpha(180),
                fontSize: 9,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
