import 'dart:typed_data';
import 'package:http/http.dart' as http;

class ApiService {
  static const String uploadUrl =
      'http://localhost/earsip_api/upload.php';

  static Future<String?> uploadFile(
      Uint8List bytes, String filename) async {
    try {
      final request =
          http.MultipartRequest('POST', Uri.parse(uploadUrl));

      request.files.add(
        http.MultipartFile.fromBytes(
          'file',
          bytes,
          filename: filename,
        ),
      );

      final response = await request.send();

      if (response.statusCode == 200) {
        final res = await response.stream.bytesToString();
        print('UPLOAD RESPONSE: $res');
        return filename;
      } else {
        print('UPLOAD FAILED: ${response.statusCode}');
        return null;
      }
    } catch (e) {
      print('UPLOAD ERROR: $e');
      return null;
    }
  }
}
