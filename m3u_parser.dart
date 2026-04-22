import 'package:http/http.dart' as http;
import '../models/channel.dart';

/// Minimal M3U / M3U8 playlist parser.
/// Supports #EXTINF with tvg-id, tvg-logo, group-title attributes.
class M3uParser {
  M3uParser._();

  static Future<List<Channel>> fromUrl(String url) async {
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode != 200) return [];
      return fromString(response.body);
    } catch (_) {
      return [];
    }
  }

  static List<Channel> fromString(String content) {
    final channels = <Channel>[];
    final lines = content.split('\n').map((l) => l.trim()).toList();

    if (lines.isEmpty || !lines.first.startsWith('#EXTM3U')) return [];

    for (int i = 0; i < lines.length - 1; i++) {
      final line = lines[i];
      if (!line.startsWith('#EXTINF')) continue;

      final streamUrl = lines[i + 1];
      if (streamUrl.isEmpty || streamUrl.startsWith('#')) continue;

      final id     = _attr(line, 'tvg-id')      ?? 'm3u_${channels.length}';
      final logo   = _attr(line, 'tvg-logo')    ?? '';
      final group  = _attr(line, 'group-title') ?? 'sports';
      final name   = _lastName(line)            ?? 'Channel ${channels.length + 1}';
      final country= _attr(line, 'tvg-country') ?? '';

      channels.add(Channel(
        id:        id,
        name:      name,
        logoUrl:   logo,
        streamUrl: streamUrl,
        category:  _normalizeGroup(group),
        country:   country,
      ));
    }

    return channels;
  }

  // ── helpers ─────────────────────────────────────────────

  static String? _attr(String line, String key) {
    final pattern = RegExp('$key="([^"]*)"');
    return pattern.firstMatch(line)?.group(1);
  }

  static String? _lastName(String line) {
    final idx = line.lastIndexOf(',');
    if (idx < 0) return null;
    final name = line.substring(idx + 1).trim();
    return name.isEmpty ? null : name;
  }

  static String _normalizeGroup(String group) {
    final g = group.toLowerCase();
    if (g.contains('foot') || g.contains('soccer') || g.contains('كرة')) return 'football';
    if (g.contains('basket'))   return 'basketball';
    if (g.contains('tennis'))   return 'tennis';
    if (g.contains('motor') || g.contains('f1')) return 'motorsport';
    return 'sports';
  }
}
