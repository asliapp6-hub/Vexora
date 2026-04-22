class Helpers {
  Helpers._();

  static String formatViewers(int count) {
    if (count >= 1000000) return '${(count / 1000000).toStringAsFixed(1)}M';
    if (count >= 1000)    return '${(count / 1000).toStringAsFixed(0)}K';
    return count.toString();
  }

  static String qualityLabel(String q) {
    switch (q) {
      case '4K':  return '4K';
      case 'FHD': return 'FHD';
      case 'HD':  return 'HD';
      default:    return q;
    }
  }

  /// Returns a 2-letter country flag emoji from an ISO-3166 code, e.g. "SA" → 🇸🇦
  static String countryFlag(String code) {
    if (code.length != 2) return '🌐';
    final base = 0x1F1E6 - 0x41;
    return String.fromCharCodes(
      code.toUpperCase().codeUnits.map((c) => base + c),
    );
  }
}
