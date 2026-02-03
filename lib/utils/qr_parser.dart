import 'dart:convert';
import '../models/contact.dart';

/// Parse incoming QR payload into a Contact model.
/// Accepts JSON with name/phone/email; otherwise falls back to storing raw text.
Contact parseContactFromQR(String raw) {
  try {
    final decoded = jsonDecode(raw);
    if (decoded is Map<String, dynamic>) {
      return Contact.fromJson(decoded);
    }
  } catch (_) {
    // ignore and fall back
  }

  // Fallback: keep raw text in note so user can edit later.
  return Contact.fromRawString(raw);
}
