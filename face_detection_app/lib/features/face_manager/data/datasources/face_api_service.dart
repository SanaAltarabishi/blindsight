import 'dart:convert';
import 'dart:io';
import 'package:face_detection_app/models/face_model.dart';
import 'package:http/http.dart' as http;

class FaceApiService {
  static const String baseUrl = 'http://192.168.101.142:8001/api/faces';

  // جلب قائمة الوجوه
  static Future<List<FaceModel>> getFaces() async {
    try {
      print('📡 Fetching faces from: $baseUrl');
      final response = await http.get(Uri.parse(baseUrl));

      print('📥 Response: ${response.statusCode}');

      if (response.statusCode == 200) {
        final data = json.decode(response.body);
        final List faces = data['faces'] ?? [];
        print('✅ Loaded ${faces.length} faces');
        return faces.map((f) => FaceModel.fromJson(f)).toList();
      } else {
        throw Exception('فشل تحميل الوجوه: ${response.statusCode}');
      }
    } catch (e) {
      print('❌ Error: $e');
      throw Exception('خطأ في الاتصال: $e');
    }
  }

  /// رفع وجه جديد
  static Future<String> uploadFace(String name, File imageFile) async {
    try {
      print('📤 Uploading face: $name');

      // قراءة الصورة
      final bytes = await imageFile.readAsBytes();
      final base64Image = base64Encode(bytes);

      // إرسال للـ API
      final response = await http.post(
        Uri.parse(baseUrl),
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'name': name,
          'image': base64Image,
        }),
      );

      print('📥 Response: ${response.statusCode}');
      final data = json.decode(response.body);

      if (response.statusCode == 200 && data['success']) {
        print('✅ Upload success');
        return data['message'];
      } else {
        throw Exception(data['error'] ?? 'فشل الرفع');
      }
    } catch (e) {
      print('❌ Error: $e');
      throw Exception('خطأ في الرفع: $e');
    }
  }

  /// حذف وجه
  static Future<String> deleteFace(String name) async {
    try {
      print('🗑️ Deleting face: $name');

      final response = await http.delete(
        Uri.parse('$baseUrl?name=$name'),
      );

      print('📥 Response: ${response.statusCode}');
      final data = json.decode(response.body);

      if (response.statusCode == 200 && data['success']) {
        print('✅ Delete success');
        return data['message'];
      } else {
        throw Exception(data['error'] ?? 'فشل الحذف');
      }
    } catch (e) {
      print('❌ Error: $e');
      throw Exception('خطأ في الحذف: $e');
    }
  }
}

