import 'dart:async';
import 'dart:io';
import 'package:google_mlkit_face_detection/google_mlkit_face_detection.dart';

class FaceDetectionService {
  static final FaceDetector _faceDetector = FaceDetector(
    options: FaceDetectorOptions(
      performanceMode: FaceDetectorMode.accurate,
      enableLandmarks: false,
      enableClassification: false,
      enableTracking: false,
    ),
  );

  static Future<bool> hasSingleFace(File imageFile) async {
    try {
      print('🔍 بدء اكتشاف الوجه...');

      final inputImage = InputImage.fromFile(imageFile);
      final faces = await _faceDetector
          .processImage(inputImage)
          .timeout(const Duration(seconds: 15));

      print('👤 تم اكتشاف ${faces.length} وجه');

      if (faces.isEmpty) {
        throw Exception('لا يوجد وجه في الصورة');
      }

      if (faces.length > 1) {
        throw Exception('يوجد ${faces.length} وجوه في الصورة');
      }

      print('✅ تم اكتشاف وجه واحد بنجاح');
      return true;
    } on TimeoutException {
      print('⏰ انتهت مهلة اكتشاف الوجه');
      throw Exception('استغرق اكتشاف الوجه وقتاً طويلاً');
    } catch (e) {
      print('❌ خطأ في اكتشاف الوجه: $e');
      rethrow;
    }
  }

  static void dispose() {
    _faceDetector.close();
  }
}