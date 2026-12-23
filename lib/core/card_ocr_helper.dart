// OWNER: ខី វណ្ណារ៉ុង ONLY — Offline BBU Student Card OCR Helper (Google ML Kit + Backend Parser)
import 'package:google_mlkit_text_recognition/google_mlkit_text_recognition.dart';
import 'package:image_picker/image_picker.dart';
import 'api_service.dart';

class CardOcrHelper {
  static Future<Map<String, dynamic>?> scanAndParseCard({
    required ImageSource source,
  }) async {
    final picked = await ImagePicker().pickImage(
      source: source,
      imageQuality: 90,
      maxWidth: 1600,
    );
    if (picked == null) return null;

    final recognizer = TextRecognizer(script: TextRecognitionScript.latin);
    try {
      final recognized = await recognizer.processImage(
        InputImage.fromFilePath(picked.path),
      );
      final rawText = recognized.text.trim();
      if (rawText.isEmpty) {
        throw Exception('រកមិនឃើញអក្សរលើរូបកាតទេ សូមថតឱ្យច្បាស់ និងមានពន្លឺគ្រប់គ្រាន់!');
      }
      final res = await ApiService.instance.parseCardOcr(rawText);
      return Map<String, dynamic>.from((res['data'] as Map?) ?? {});
    } finally {
      await recognizer.close();
    }
  }
}
