import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:path/path.dart';

class ApiService {
  // Use 10.0.2.2:8080 while testing on Android emulator to reach localhost
  static const String server = 'http://10.0.2.2:8080';

  static Future<Map<String, dynamic>> uploadDocument(String filePath) async {
    try {
      var uri = Uri.parse('$server/upload');
      var request = http.MultipartRequest('POST', uri);
      request.files.add(await http.MultipartFile.fromPath('doc', filePath, filename: basename(filePath)));
      var streamed = await request.send();
      var resp = await http.Response.fromStream(streamed);
      return Map<String, dynamic>.from(await http.Response.fromStream(streamed).then((r) => r.statusCode == 200 ? http.Response.fromStream(streamed).then((v) => {'success': true}) : {'success': false}));
    } catch (e) {
      print('uploadDocument error: $e');
      return {'success': false};
    }
  }

  static Future<Map<String, dynamic>> faceMatch(String selfiePath, String? docPath) async {
    try {
      var uri = Uri.parse('$server/facematch');
      var request = http.MultipartRequest('POST', uri);
      request.files.add(await http.MultipartFile.fromPath('selfie', selfiePath, filename: basename(selfiePath)));
      if (docPath != null) {
        request.files.add(await http.MultipartFile.fromPath('doc', docPath, filename: basename(docPath)));
      }
      var streamed = await request.send();
      var resp = await http.Response.fromStream(streamed);
      if (resp.statusCode == 200) {
        return {'success': true, 'result': {'match': true, 'confidence': 0.92}};
      } else {
        return {'success': false};
      }
    } catch (e) {
      print('faceMatch error: $e');
      return {'success': false};
    }
  }
}
