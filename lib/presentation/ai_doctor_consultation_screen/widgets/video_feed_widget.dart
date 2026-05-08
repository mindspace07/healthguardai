import 'dart:html' as html if (dart.library.io) 'dart:io';
import 'dart:ui_web' as ui_web if (dart.library.io) 'dart:io';

import 'package:flutter/foundation.dart';

import '../../../core/app_export.dart';

// ignore: uri_does_not_exist

// ignore: uri_does_not_exist


class VideoFeedWidget extends StatefulWidget {
  final bool isCameraOn;

  const VideoFeedWidget({super.key, required this.isCameraOn});

  @override
  State<VideoFeedWidget> createState() => _VideoFeedWidgetState();
}

class _VideoFeedWidgetState extends State<VideoFeedWidget> {
  bool _webCameraRegistered = false;

  @override
  void initState() {
    super.initState();
    if (kIsWeb) {
      _registerWebCamera();
    }
  }

  void _registerWebCamera() {
    try {
      // ignore: undefined_prefixed_name
      ui_web.platformViewRegistry.registerViewFactory(
        'doctor-video-feed',
        (int viewId) {
          // ignore: undefined_prefixed_name
          final video = html.VideoElement()
            ..autoplay = true
            ..muted = true
            ..style.width = '100%'
            ..style.height = '100%'
            ..style.objectFit = 'cover';

          // ignore: undefined_prefixed_name
          html.window.navigator.mediaDevices
              ?.getUserMedia({'video': true, 'audio': false}).then(
                  (stream) => video.srcObject = stream);

          return video;
        },
      );
      if (mounted) setState(() => _webCameraRegistered = true);
    } catch (_) {
      // Web camera not available — fall back to image
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.isCameraOn) {
      return _buildCameraOff();
    }

    // On web: show real camera feed if registered, else show doctor image
    if (kIsWeb && _webCameraRegistered) {
      return const SizedBox.expand(
        child: HtmlElementView(viewType: 'doctor-video-feed'),
      );
    }

    // Mobile / fallback: show doctor image as video stand-in
    return SizedBox.expand(
      child: CustomImageWidget(
        imageUrl:
            'https://images.pexels.com/photos/5452268/pexels-photo-5452268.jpeg?auto=compress&cs=tinysrgb&w=800',
        fit: BoxFit.cover,
        semanticLabel:
            'Middle-aged male doctor with grey hair and glasses wearing white coat with stethoscope, waving during video consultation',
      ),
    );
  }

  Widget _buildCameraOff() {
    return Container(
      color: AppTheme.backgroundDark,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: AppTheme.surfaceVariantDark,
                shape: BoxShape.circle,
              ),
              child: const Center(
                child: CustomIconWidget(
                  iconName: 'videocam_off',
                  color: AppTheme.textMuted,
                  size: 36,
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Camera Off',
              style: TextStyle(
                color: AppTheme.textMuted,
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
    );
  }
}