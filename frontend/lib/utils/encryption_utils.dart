import 'dart:io';
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:path_provider/path_provider.dart';

class EncryptionUtils {
  static final _key = encrypt.Key.fromUtf8('12345678901234567890123456789012'); // 32 chars
  static final _iv = encrypt.IV.fromLength(16);

  static Future<File> encryptFile(File inputFile) async {
    final encrypter = encrypt.Encrypter(encrypt.AES(_key));
    final bytes = await inputFile.readAsBytes();
    final encrypted = encrypter.encryptBytes(bytes, iv: _iv);

    final dir = await getApplicationDocumentsDirectory();
    final outputPath = '${dir.path}/${inputFile.uri.pathSegments.last}.enc';
    final encryptedFile = File(outputPath);
    await encryptedFile.writeAsBytes(encrypted.bytes);

    print('🔐 [ENCRYPT] Original: ${inputFile.path}');
    print('💾 [ENCRYPT] Saved to: $outputPath');
    return encryptedFile;
  }

  static Future<File> decryptFile(File encryptedFile, {String? outputName}) async {
    final encrypter = encrypt.Encrypter(encrypt.AES(_key));
    final bytes = await encryptedFile.readAsBytes();
    final decrypted = encrypter.decryptBytes(encrypt.Encrypted(bytes), iv: _iv);

    final dir = await getApplicationDocumentsDirectory();
    final name = outputName ?? encryptedFile.uri.pathSegments.last.replaceAll('.enc', '');
    final outputPath = '${dir.path}/$name';
    final outputFile = File(outputPath);
    await outputFile.writeAsBytes(decrypted);

    print('🔓 [DECRYPT] Source: ${encryptedFile.path}');
    print('💾 [DECRYPT] Restored to: $outputPath');
    return outputFile;
  }

  /// Optional helper to view all files in app document directory
  static Future<List<String>> listAppFiles() async {
    final dir = await getApplicationDocumentsDirectory();
    final files = dir.listSync();
    return files.map((f) => f.path).toList();
  }
}

