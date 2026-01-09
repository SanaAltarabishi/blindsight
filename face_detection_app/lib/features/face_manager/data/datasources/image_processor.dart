import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:image/image.dart' as img;

//top level isolate:
Future<String> _resizeImageInIsolate(String imagePath) async {
  try {
    final file = File(imagePath);
    final imageBytes = await file.readAsBytes();
    final originalImage = img.decodeImage(imageBytes);

    if (originalImage == null) {
      throw Exception('فشل قراءة الصورة');
    }

    final width = originalImage.width;
    final height = originalImage.height;

    // لا حاجة للتصغير
    if (width <= 1200 && height <= 1200) {
      return imagePath;
    }

    // حساب الحجم الجديد
    final maxDimension = 1200;
    final scale = maxDimension / (width > height ? width : height);
    final newWidth = (width * scale).toInt();
    final newHeight = (height * scale).toInt();

    // تصغير
    final resizedImage = img.copyResize(
      originalImage,
      width: newWidth,
      height: newHeight,
      interpolation: img.Interpolation.cubic,
    );

    // حفظ
    final resizedPath = '${imagePath}_processed.jpg';
    final resizedFile = File(resizedPath);
    await resizedFile.writeAsBytes(
      img.encodeJpg(resizedImage, quality: 92),
    );

    return resizedPath;
  } catch (e) {
    debugPrint('❌ خطأ في معالجة الصورة: $e');
    rethrow;
  }
}

class ImageProcessor {
  // معالجة الصورة في Isolate منفصل
  static Future<File> resizeImage(File originalFile) async {
    debugPrint('📐 بدء معالجة الصورة في Isolate...');

    // تشغيل المعالجة في Isolate منفصل
    final processedPath = await compute(_resizeImageInIsolate, originalFile.path);

    debugPrint(' تم معالجة الصورة بنجاح');
    return File(processedPath);
  }
}