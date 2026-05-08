import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

enum HealthStatus { low, medium, high, normal, critical, stable }

class StatusBadgeWidget extends StatelessWidget {
  final HealthStatus status;
  final String? customLabel;
  final bool compact;

  const StatusBadgeWidget({
    super.key,
    required this.status,
    this.customLabel,
    this.compact = false,
  });

  @override
  Widget build(BuildContext context) {
    final config = _getConfig();
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: compact ? 8 : 12,
        vertical: compact ? 3 : 5,
      ),
      decoration: BoxDecoration(
        color: config.backgroundColor,
        borderRadius: BorderRadius.circular(999),
        border: Border.all(color: config.borderColor, width: 1),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: compact ? 5 : 6,
            height: compact ? 5 : 6,
            decoration: BoxDecoration(
              color: config.dotColor,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: compact ? 4 : 5),
          Text(
            customLabel ?? config.label,
            style: TextStyle(
              color: config.textColor,
              fontSize: compact ? 10 : 11,
              fontWeight: FontWeight.w600,
              letterSpacing: 0.3,
            ),
          ),
        ],
      ),
    );
  }

  _StatusConfig _getConfig() {
    switch (status) {
      case HealthStatus.low:
        return _StatusConfig(
          label: 'Low Risk',
          dotColor: AppTheme.success,
          textColor: AppTheme.success,
          backgroundColor: AppTheme.successContainer,
          borderColor: AppTheme.success.withAlpha(60),
        );
      case HealthStatus.medium:
        return _StatusConfig(
          label: 'Medium Risk',
          dotColor: AppTheme.warning,
          textColor: AppTheme.warning,
          backgroundColor: AppTheme.warningContainer,
          borderColor: AppTheme.warning.withAlpha(60),
        );
      case HealthStatus.high:
        return _StatusConfig(
          label: 'High Risk',
          dotColor: AppTheme.errorColor,
          textColor: AppTheme.errorColor,
          backgroundColor: AppTheme.errorContainer,
          borderColor: AppTheme.errorColor.withAlpha(60),
        );
      case HealthStatus.normal:
        return _StatusConfig(
          label: 'Normal',
          dotColor: AppTheme.success,
          textColor: AppTheme.success,
          backgroundColor: AppTheme.successContainer,
          borderColor: AppTheme.success.withAlpha(60),
        );
      case HealthStatus.critical:
        return _StatusConfig(
          label: 'Critical',
          dotColor: AppTheme.errorColor,
          textColor: AppTheme.errorColor,
          backgroundColor: AppTheme.errorContainer,
          borderColor: AppTheme.errorColor.withAlpha(60),
        );
      case HealthStatus.stable:
        return _StatusConfig(
          label: 'Stable',
          dotColor: AppTheme.primary,
          textColor: AppTheme.primary,
          backgroundColor: AppTheme.primaryContainer,
          borderColor: AppTheme.primary.withAlpha(60),
        );
    }
  }
}

class _StatusConfig {
  final String label;
  final Color dotColor;
  final Color textColor;
  final Color backgroundColor;
  final Color borderColor;

  _StatusConfig({
    required this.label,
    required this.dotColor,
    required this.textColor,
    required this.backgroundColor,
    required this.borderColor,
  });
}
