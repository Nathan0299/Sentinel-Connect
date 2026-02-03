import 'dart:io';
import 'package:flutter/foundation.dart'; // for debugPrint
import 'package:encrypt/encrypt.dart' as encrypt;
import 'package:path_provider/path_provider.dart';

/// Utility class for AES file encryption/decryption.
/// Used in Sentinel-Connect for secure local/offline file handling.
class EncryptionUtils {
  // 32-byte AES key (256-bit)
  static final _key = encrypt.Key.fromUtf8(
    '12345678901234567890123456789012',
  );

  // 16-byte initialization vector (IV)
  static final _iv = encrypt.IV.fromLength(16);

  /// Encrypts a file using AES-256 and saves it as `<original>.enc`
  static Future<File> encryptFile(File inputFile) async {
    try {
      final encrypter = encrypt.Encrypter(encrypt.AES(_key));
      final bytes = await inputFile.readAsBytes();
      final encrypted = encrypter.encryptBytes(bytes, iv: _iv);

      final dir = await getApplicationDocumentsDirectory();
      final outputPath = '${dir.path}/${inputFile.uri.pathSegments.last}.enc';
      final encryptedFile = File(outputPath);
      await encryptedFile.writeAsBytes(encrypted.bytes);

      if (kDebugMode) {
        debugPrint('🔐 [ENCRYPT] Original: ${inputFile.path}');
        debugPrint('💾 [ENCRYPT] Saved to: $outputPath');
      }

      return encryptedFile;
    } catch (e) {
      throw Exception('Encryption failed: $e');
    }
  }

  /// Decrypts an AES-encrypted file and restores it as `<original>`
  static Future<File> decryptFile(File encryptedFile, {String? outputName}) async {
    try {
      final encrypter = encrypt.Encrypter(encrypt.AES(_key));
      final bytes = await encryptedFile.readAsBytes();
      final decrypted = encrypter.decryptBytes(encrypt.Encrypted(bytes), iv: _iv);

      final dir = await getApplicationDocumentsDirectory();
      final name = outputName ??
          encryptedFile.uri.pathSegments.last.replaceAll('.enc', '');
      final outputPath = '${dir.path}/$name';
      final outputFile = File(outputPath);
      await outputFile.writeAsBytes(decrypted);

      if (kDebugMode) {
        debugPrint('🔓 [DECRYPT] Source: ${encryptedFile.path}');
        debugPrint('💾 [DECRYPT] Restored to: $outputPath');
      }

      return outputFile;
    } catch (e) {
      throw Exception('Decryption failed: $e');
    }
  }

  /// Lists all files currently stored in the app’s documents directory.
  static Future<List<String>> listAppFiles() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final files = dir.listSync();
      return files.map((f) => f.path).toList();
    } catch (e) {
      throw Exception('Failed to list app files: $e');
    }
  }
}
