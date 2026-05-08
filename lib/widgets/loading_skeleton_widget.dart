import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class LoadingSkeletonWidget extends StatefulWidget {
  final double width;
  final double height;
  final double borderRadius;

  const LoadingSkeletonWidget({
    super.key,
    required this.width,
    required this.height,
    this.borderRadius = 8,
  });

  @override
  State<LoadingSkeletonWidget> createState() => _LoadingSkeletonWidgetState();
}

class _LoadingSkeletonWidgetState extends State<LoadingSkeletonWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..repeat();
    _animation = Tween<double>(begin: -1.0, end: 2.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOutSine),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (_, __) {
        return Container(
          width: widget.width,
          height: widget.height,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(widget.borderRadius),
            gradient: LinearGradient(
              begin: Alignment.centerLeft,
              end: Alignment.centerRight,
              stops: [
                (_animation.value - 0.3).clamp(0.0, 1.0),
                _animation.value.clamp(0.0, 1.0),
                (_animation.value + 0.3).clamp(0.0, 1.0),
              ],
              colors: [
                AppTheme.surfaceVariantDark,
                AppTheme.surfaceVariantDark.withAlpha(160),
                AppTheme.surfaceVariantDark,
              ],
            ),
          ),
        );
      },
    );
  }
}

class SkeletonHomeScreen extends StatelessWidget {
  const SkeletonHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 16),
          Row(
            children: [
              const LoadingSkeletonWidget(
                width: 180,
                height: 48,
                borderRadius: 12,
              ),
              const Spacer(),
              const LoadingSkeletonWidget(
                width: 40,
                height: 40,
                borderRadius: 20,
              ),
              const SizedBox(width: 8),
              const LoadingSkeletonWidget(
                width: 40,
                height: 40,
                borderRadius: 20,
              ),
            ],
          ),
          const SizedBox(height: 24),
          const LoadingSkeletonWidget(
            width: double.infinity,
            height: 120,
            borderRadius: 20,
          ),
          const SizedBox(height: 24),
          Row(
            children: List.generate(
              4,
              (i) => Padding(
                padding: const EdgeInsets.only(right: 16),
                child: Column(
                  children: [
                    LoadingSkeletonWidget(
                      width: 56,
                      height: 56,
                      borderRadius: 28,
                    ),
                    const SizedBox(height: 6),
                    LoadingSkeletonWidget(
                      width: 48,
                      height: 10,
                      borderRadius: 5,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 24),
          ...List.generate(
            3,
            (i) => Padding(
              padding: const EdgeInsets.only(bottom: 12),
              child: LoadingSkeletonWidget(
                width: double.infinity,
                height: 160,
                borderRadius: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
