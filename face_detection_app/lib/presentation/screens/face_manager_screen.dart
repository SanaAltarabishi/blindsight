import 'dart:io';
import 'package:face_detection_app/presentation/providers/face_manager_notifier.dart';
import 'package:face_detection_app/presentation/providers/face_manager_providers.dart';
import 'package:face_detection_app/presentation/widgets/empty_faces_widget.dart';
import 'package:face_detection_app/presentation/widgets/face_card.dart';
import 'package:face_detection_app/presentation/widgets/loading_widget.dart';
import 'package:face_detection_app/presentation/widgets/name_dialog_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:face_detection_app/core/config/app_colors.dart';
import 'package:face_detection_app/core/config/app_strings.dart';
import 'package:face_detection_app/features/face_manager/domain/entities/face_entity.dart';
import 'package:image_picker/image_picker.dart';
import '../widgets/delete_face_dialog.dart';
import '../widgets/error_widget.dart';

class FaceManagerPage extends ConsumerWidget {
  const FaceManagerPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final state = ref.watch(faceManagerNotifierProvider);
    final notifier = ref.read(faceManagerNotifierProvider.notifier);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        title: const Text(
          AppStrings.faceManagerTitle,
          style: TextStyle(
            fontWeight: FontWeight.w400,
            color: AppColors.scaffoldBackground,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        actions: [
          if (!state.isLoading && !state.isProcessingImage)
            IconButton(
              icon: const Icon(
                Icons.refresh_rounded,
                color: AppColors.scaffoldBackground,
              ),
              onPressed: notifier.loadFaces,
              tooltip: AppStrings.refreshTooltip,
            ),
        ],
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              // top → bottom
              Color.fromRGBO(68, 84, 106, 1), // AppColors.background-like
              Colors.white,
            ],
          ),
        ),
        child: Stack(
          children: [
            _buildBody(state, notifier, ref, context),
            if (state.isProcessingImage)
              _buildProcessingOverlay(state, context),
          ],
        ),
      ),
      floatingActionButton: _buildFloatingActionButton(
        state,
        notifier,
        context,
      ),
    );
  }

  Widget _buildBody(
    FaceManagerState state,
    FaceManagerNotifier notifier,
    WidgetRef ref,
    BuildContext context,
  ) {
    if (state.isLoading) {
      return LoadingWidget();
    }

    if (state.errorMessage != null) {
      return ErrorAppWidget(
        errorMessage: state.errorMessage!,
        onPressed: notifier.loadFaces,
      );
    }

    if (state.faces.isEmpty) {
      return EmptyFacesWidget();
    }

    return Padding(
      padding: const EdgeInsets.all(16),
      child: GridView.builder(
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.75,
        ),
        itemCount: state.faces.length,
        itemBuilder: (context, index) {
          final face = state.faces[index];
          return FaceCard(
            face: face,
            onDelete: () => _onDeleteFace(context, ref, face),
          );
        },
      ),
    );
  }

  //_______________________________________
  Future<void> _onDeleteFace(
    BuildContext context,
    WidgetRef ref,
    FaceEntity face,
  ) async {
    final notifier = ref.read(faceManagerNotifierProvider.notifier);
    final confirm = await showDialog<bool>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return DeleteFaceDialog(faceName: face.name);
      },
    );
    if (confirm == true) {
      try {
        final msg = await notifier.deleteFace(face);
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Row(
                children: [
                  const Icon(Icons.delete_sweep, color: Colors.white),
                  const SizedBox(width: 12),
                  Expanded(child: Text(msg)),
                ],
              ),
              backgroundColor: AppColors.success,
            ),
          );
        }
      } catch (_) {
        // Error already stored in state; just show snackbar:
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: const Text('delete face failed'),
              backgroundColor: AppColors.error,
            ),
          );
        }
      }
    }
  }
  //_______________________________________

  Widget _buildProcessingOverlay(FaceManagerState state, BuildContext context) {
    return Container(
      color: Colors.black.withOpacity(0.25),
      child: Center(
        child: Container(
          margin: const EdgeInsets.symmetric(horizontal: 32),
          decoration: BoxDecoration(
            color: AppColors.background,
            border: Border.all(color: AppColors.scaffoldBackground, width: 0.5),
            borderRadius: BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.2),
                blurRadius: 24,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(24, 24, 24, 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Icon + title row (similar to name dialog header)
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.15),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.hourglass_bottom_rounded,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(width: 12),
                    Text(
                      AppStrings.processing,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        color: Colors.white,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),

                // Circular loader
                SizedBox(
                  width: 50,
                  height: 50,
                  child: CircularProgressIndicator(
                    strokeWidth: 4.5,
                    valueColor: const AlwaysStoppedAnimation<Color>(
                      Colors.white,
                    ),
                    backgroundColor: Colors.white.withOpacity(0.2),
                  ),
                ),
                const SizedBox(height: 20),

                // Step text
                Text(
                  state.processingStep,
                  style: TextStyle(
                    fontSize: 14,
                    color: Colors.white.withOpacity(0.9),
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
  //_______________________________________

  Widget _buildFloatingActionButton(
    FaceManagerState state,
    FaceManagerNotifier notifier,
    BuildContext context,
  ) {
    return FloatingActionButton.extended(
      onPressed:
          state.isProcessingImage ||
              state.isLoading ||
              state.errorMessage != null
          ? null
          : () async {
              // pick image
              final picker = ImagePicker();
              final XFile? image = await picker.pickImage(
                source: ImageSource.gallery,
                imageQuality: 90,
              );
              if (image == null) return;

              // ask for name
              final name = await _showNameDialog(context);
              if (name == null || name.trim().isEmpty) return;

              final file = File(image.path);

              try {
                await notifier.addFaceFlow(name, file);
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('تم إضافة الوجه بنجاح'),
                      backgroundColor: AppColors.success,
                    ),
                  );
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text(e.toString()),
                      backgroundColor: AppColors.error,
                    ),
                  );
                }
              }
            },
      icon: Icon(
        state.isProcessingImage ? Icons.hourglass_bottom : Icons.add_a_photo,
        color: AppColors.scaffoldBackground,
      ),
      label: Text(
        state.isProcessingImage
            ? AppStrings.processingButton
            : AppStrings.addFaceButton,
        style: const TextStyle(
          fontWeight: FontWeight.bold,
          color: AppColors.scaffoldBackground,
        ),
      ),
      backgroundColor:
          (state.isProcessingImage ||
              state.isLoading ||
              state.errorMessage != null)
          ? AppColors.background.withOpacity(0.5)
          : AppColors.background,
      elevation: (state.isProcessingImage || state.isLoading) ? 2 : 6,
    );
  }
  //_______________________________________

  Future<String?> _showNameDialog(BuildContext context) async {
    final controller = TextEditingController();
    final formKey = GlobalKey<FormState>();

    return showDialog<String>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return NameDialogWidget(formKey: formKey, controller: controller);
      },
    );
  }
}
