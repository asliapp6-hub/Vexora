import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:video_player/video_player.dart';
import 'package:chewie/chewie.dart';
import 'package:wakelock_plus/wakelock_plus.dart';
import '../models/channel.dart';
import '../theme/app_theme.dart';
import '../providers/favorites_provider.dart';
import '../utils/helpers.dart';
import '../widgets/live_badge.dart';

class PlayerScreen extends StatefulWidget {
  final Channel channel;
  const PlayerScreen({super.key, required this.channel});

  @override
  State<PlayerScreen> createState() => _PlayerScreenState();
}

class _PlayerScreenState extends State<PlayerScreen> {
  VideoPlayerController? _vpc;
  ChewieController?      _chewieCtrl;
  bool _loading  = true;
  bool _hasError = false;

  @override
  void initState() {
    super.initState();
    WakelockPlus.enable();
    _initPlayer();
  }

  Future<void> _initPlayer() async {
    try {
      _vpc = VideoPlayerController.networkUrl(
        Uri.parse(widget.channel.streamUrl),
        httpHeaders: const {'User-Agent': 'VexoraApp/1.0'},
      );
      await _vpc!.initialize();

      _chewieCtrl = ChewieController(
        videoPlayerController: _vpc!,
        autoPlay:              true,
        looping:               false,
        allowFullScreen:       true,
        allowMuting:           true,
        showControlsOnInitialize: false,
        placeholder: _buildPlaceholder(),
        materialProgressColors: ChewieProgressColors(
          playedColor:     AppTheme.primary,
          handleColor:     AppTheme.primary,
          backgroundColor: AppTheme.border,
          bufferedColor:   AppTheme.primary.withOpacity(0.3),
        ),
        customControls: const MaterialControls(),
      );

      if (mounted) setState(() => _loading = false);
    } catch (_) {
      if (mounted) setState(() { _loading = false; _hasError = true; });
    }
  }

  @override
  void dispose() {
    WakelockPlus.disable();
    _chewieCtrl?.dispose();
    _vpc?.dispose();
    SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);
    SystemChrome.setEnabledSystemUIMode(SystemUiMode.edgeToEdge);
    super.dispose();
  }

  // ─────────────────────────────────────────────────────────────
  @override
  Widget build(BuildContext context) {
    final ch     = widget.channel;
    final favProv = context.watch<FavoritesProvider>();
    final isFav  = favProv.isFav(ch.id);

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          children: [
            // ── Video player ────────────────────────────
            _buildVideoArea(),

            // ── Channel info ────────────────────────────
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // header row
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _logo(ch),
                        const SizedBox(width: 14),
                        Expanded(child: _info(ch)),
                        const SizedBox(width: 10),
                        _favBtn(isFav, () => favProv.toggle(ch.id)),
                      ],
                    ),
                    const SizedBox(height: 20),
                    _streamInfoCard(ch),
                    const SizedBox(height: 14),
                    _externalBtn(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  // ── Video area ───────────────────────────────────────────────
  Widget _buildVideoArea() {
    final ratio = MediaQuery.of(context).size.width / (16 / 9 * 1.0);
    return Container(
      width: double.infinity,
      height: MediaQuery.of(context).size.width * 9 / 16,
      color: Colors.black,
      child: _loading
          ? _buildLoader()
          : _hasError
              ? _buildError()
              : (_chewieCtrl != null
                  ? Chewie(controller: _chewieCtrl!)
                  : _buildPlaceholder()),
    );
  }

  Widget _buildLoader() => const Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 44, height: 44,
          child: CircularProgressIndicator(
            strokeWidth: 2, color: AppTheme.primary,
            backgroundColor: AppTheme.border,
          ),
        ),
        SizedBox(height: 14),
        Text('جاري تحميل البث...',
            style: TextStyle(color: AppTheme.textSecondary, fontSize: 13)),
      ],
    ),
  );

  Widget _buildError() => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.signal_wifi_bad_rounded,
            color: AppTheme.textMuted, size: 48),
        const SizedBox(height: 14),
        const Text('تعذّر تحميل البث',
            style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 16, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        const Text('تحقق من الاتصال بالإنترنت',
            style: TextStyle(color: AppTheme.textMuted, fontSize: 12)),
        const SizedBox(height: 18),
        OutlinedButton.icon(
          onPressed: () {
            setState(() { _loading = true; _hasError = false; });
            _initPlayer();
          },
          icon: const Icon(Icons.refresh_rounded, size: 16),
          label: const Text('إعادة المحاولة'),
        ),
      ],
    ),
  );

  Widget _buildPlaceholder() => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 64, height: 64,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: AppTheme.primary.withOpacity(0.1),
            border: Border.all(color: AppTheme.primary.withOpacity(0.3), width: 2),
          ),
          child: const Icon(Icons.play_circle_outline_rounded,
              color: AppTheme.primary, size: 36),
        ),
        const SizedBox(height: 12),
        Text(widget.channel.name,
            style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 15, fontWeight: FontWeight.w700)),
      ],
    ),
  );

  // ── Sub-widgets ──────────────────────────────────────────────
  Widget _logo(Channel ch) => Container(
    width: 54, height: 54,
    decoration: BoxDecoration(
      color: AppTheme.surfaceLight,
      borderRadius: BorderRadius.circular(12),
      border: Border.all(color: AppTheme.border),
    ),
    padding: const EdgeInsets.all(8),
    child: Image.network(ch.logoUrl, fit: BoxFit.contain,
        errorBuilder: (_, __, ___) =>
            const Icon(Icons.tv_rounded, color: AppTheme.primary)),
  );

  Widget _info(Channel ch) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Row(
        children: [
          Flexible(
            child: Text(ch.name,
                style: const TextStyle(
                    color: AppTheme.textPrimary,
                    fontSize: 18, fontWeight: FontWeight.w800)),
          ),
          if (ch.isLive) ...[
            const SizedBox(width: 8),
            const LiveBadge(),
          ],
        ],
      ),
      if (ch.currentProgram != null) ...[
        const SizedBox(height: 4),
        Text(ch.currentProgram!,
            style: const TextStyle(
                color: AppTheme.textSecondary, fontSize: 13)),
      ],
      const SizedBox(height: 8),
      Wrap(
        spacing: 8,
        children: [
          _Chip(ch.quality,   AppTheme.gold),
          _Chip(Helpers.countryFlag(ch.country) + ' ' + ch.country,
              AppTheme.textMuted),
          if (ch.viewers > 0)
            _Chip('👁 ${Helpers.formatViewers(ch.viewers)}', AppTheme.primary),
        ],
      ),
    ],
  );

  Widget _favBtn(bool isFav, VoidCallback onTap) => GestureDetector(
    onTap: onTap,
    child: AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: isFav
            ? AppTheme.accent.withOpacity(0.12)
            : AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(
            color: isFav
                ? AppTheme.accent.withOpacity(0.5)
                : AppTheme.border),
      ),
      child: Icon(
        isFav ? Icons.favorite_rounded : Icons.favorite_border_rounded,
        color: isFav ? AppTheme.accent : AppTheme.textMuted,
        size: 22,
      ),
    ),
  );

  Widget _streamInfoCard(Channel ch) => Container(
    padding: const EdgeInsets.all(16),
    decoration: BoxDecoration(
      color: AppTheme.surface,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: AppTheme.border),
    ),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('معلومات البث',
            style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 14, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        _InfoRow(Icons.videocam_rounded,      'الجودة',     ch.quality),
        _InfoRow(Icons.language_rounded,      'البروتوكول', 'HLS / M3U8'),
        _InfoRow(Icons.flag_rounded,          'الدولة',     ch.country),
        _InfoRow(Icons.circle_outlined,       'الحالة',
            ch.isLive ? 'بث مباشر' : 'مسجّل',
            valueColor: ch.isLive ? AppTheme.live : AppTheme.textSecondary),
      ],
    ),
  );

  Widget _externalBtn() => SizedBox(
    width: double.infinity,
    child: ElevatedButton.icon(
      onPressed: () {},
      icon: const Icon(Icons.open_in_new_rounded, size: 16),
      label: const Text('فتح بمشغل خارجي'),
    ),
  );
}

// ── Reusable small widgets ───────────────────────────────────────────

class _Chip extends StatelessWidget {
  final String text; final Color color;
  const _Chip(this.text, this.color);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(6),
    ),
    child: Text(text,
        style: TextStyle(color: color,
            fontSize: 11, fontWeight: FontWeight.w600)),
  );
}

class _InfoRow extends StatelessWidget {
  final IconData icon; final String label, value; final Color? valueColor;
  const _InfoRow(this.icon, this.label, this.value, {this.valueColor});
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 9),
    child: Row(
      children: [
        Icon(icon, size: 14, color: AppTheme.textMuted),
        const SizedBox(width: 8),
        Text(label,
            style: const TextStyle(
                color: AppTheme.textSecondary, fontSize: 12)),
        const Spacer(),
        Text(value,
            style: TextStyle(
                color: valueColor ?? AppTheme.textPrimary,
                fontSize: 12, fontWeight: FontWeight.w600)),
      ],
    ),
  );
}
