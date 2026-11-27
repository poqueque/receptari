import 'package:flutter/material.dart';
import 'package:receptari/styles/app_styles.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.message,
    this.action,
  });

  final IconData icon;
  final String message;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: .min,
        children: [
          Icon(icon, size: 80, color: AppStyles.primary),
          AppStyles.mediumSeparator,
          Text(message),
          AppStyles.mediumSeparator,
          ?action,
        ],
      ),
    );
  }
}
