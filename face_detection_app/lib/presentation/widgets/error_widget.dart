import 'package:flutter/material.dart';
import '../../core/config/app_colors.dart';
import '../../core/config/app_strings.dart';

class ErrorAppWidget extends StatelessWidget {
  final void Function()? onPressed;
  final String errorMessage;
  const ErrorAppWidget({super.key, this.onPressed, required this.errorMessage});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.error_outline, size: 80, color: AppColors.error),
          const SizedBox(height: 24),
          Text(
            errorMessage,
            textAlign: TextAlign.center,
            style: TextStyle(color: AppColors.error, fontSize: 16, height: 1.5),
          ),
          const SizedBox(height: 32),
          ElevatedButton.icon(
            onPressed: onPressed,
            icon: const Icon(
              Icons.refresh,
              color: AppColors.scaffoldBackground,
            ),
            label: const Text(
              AppStrings.retry,
              style: TextStyle(color: AppColors.scaffoldBackground),
            ),
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(horizontal: 40, vertical: 16),
              backgroundColor: AppColors.background,
            ),
          ),
        ],
      ),
    );
  }
}
