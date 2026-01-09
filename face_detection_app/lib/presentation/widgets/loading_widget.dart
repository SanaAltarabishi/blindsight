import 'package:face_detection_app/core/config/app_colors.dart';
import 'package:flutter/material.dart';

import '../../core/config/app_strings.dart';

class LoadingWidget extends StatelessWidget {
  const LoadingWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircularProgressIndicator(color: AppColors.background),
          SizedBox(height: 16),
          Text(
            AppStrings.loading,
            style: TextStyle(color: AppColors.background),
          ),
        ],
      ),
    );
  }
}
