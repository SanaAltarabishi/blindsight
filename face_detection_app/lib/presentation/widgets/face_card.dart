import 'dart:convert';
import 'package:face_detection_app/core/config/app_colors.dart';
import 'package:face_detection_app/core/config/app_strings.dart';
import 'package:face_detection_app/features/face_manager/domain/entities/face_entity.dart';
import 'package:flutter/material.dart';

class FaceCard extends StatelessWidget {
  final FaceEntity face;
  final VoidCallback onDelete;

  const FaceCard({super.key, required this.face, required this.onDelete});

  @override
  Widget build(BuildContext context) {
    final imageBytes = base64Decode(face.imageBase64.split(',')[1]);

    return Card(
      color: Colors.white.withOpacity(0.9),
      elevation: 6,
      shape: RoundedRectangleBorder(
        side: BorderSide(color: AppColors.background,width: 2),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          // الصورة
          Expanded(
            child: ClipRRect(
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(16),
              ),
              child: Image.memory(
                imageBytes,
                fit: BoxFit.cover,
                // loadingBuilder: (context, child, loadingProgress) {
                //   if (loadingProgress == null) return child;
                //   return const Center(
                //     child: CircularProgressIndicator(),
                //   );
                //    },
              ),
            ),
          ),

          // المعلومات
          Padding(
            padding: const EdgeInsets.all(12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  face.name,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Text(
                  face.sizeFormatted,
                  style: const TextStyle(fontSize: 12, color: Colors.grey),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: onDelete,
                    icon: const Icon(Icons.delete, size: 18),
                    label: const Text(AppStrings.delete),
                    style: OutlinedButton.styleFrom(
                      foregroundColor: AppColors.error,
                      side: const BorderSide(color: AppColors.error),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
