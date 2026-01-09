import 'package:face_detection_app/core/config/app_colors.dart';
import 'package:face_detection_app/core/config/app_strings.dart';
import 'package:flutter/material.dart';

class EmptyFacesWidget extends StatelessWidget {
  const EmptyFacesWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(25),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [AppColors.primaryLight, Colors.white],
              ),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  blurRadius: 16,
                  offset: const Offset(0, 8),
                ),
              ],
            ),
            child: Icon(
              Icons.face_retouching_natural,
              size: 80,
              color: AppColors.background.withOpacity(0.5),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            AppStrings.emptyFacesTitle,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.white, // AppColors.textPrimary,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            AppStrings.emptyFacesSubtitle,
            style: TextStyle(
              color: Colors.black38,
              fontSize: 14,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }
}
