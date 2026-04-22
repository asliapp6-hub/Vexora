import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:provider/provider.dart';
import '../models/channel.dart';
import '../theme/app_theme.dart';
import '../utils/helpers.dart';
import '../providers/favorites_provider.dart';
import 'live_badge.dart';

class ChannelCard extends StatefulWidget {
  final Channel  channel;
  final VoidCallback onTap;
  final Duration animDelay;

  const ChannelCard({
    super.key,
    required this.channel,
    required this.onTap,
    this.animDelay = Duration.zero,
  });

  @override
  State<ChannelCard> createState() => _ChannelCardState();
}

class _ChannelCardState extends State<ChannelCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _ctrl;
  late final Animation<double>   _scale, _opacity;
  bool _pressed = false;

  @override
  void initState() {
    super.initState();
    _ctrl = AnimationController(
        vsync: this, duration: const Duration(milliseconds: 450));
    _scale   = Tween<double>(begin: 0.85, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl, curve: Curves.elasticOut));
    _opacity = Tween<double>(begin: 0.0, end: 1.0)
        .animate(CurvedAnimation(parent: _ctrl,
            curve: const Interval(0, 0.5, curve: Curves.easeIn)));

    Future.delayed(widget.animDelay, () { if (mounted) _ctrl.forward(); });
  }

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final favProv = context.watch<FavoritesProvider>();
    final isFav   = favProv.isFav(widget.channel.id);
    final ch      = widget.channel;

    return AnimatedBuilder(
      animation: _ctrl,
      builder: (_, child) => Transform.scale(
        scale: _scale.value,
        child: Opacity(opacity: _opacity.value, child: child),
      ),
      child: GestureDetector(
        onTapDown:   (_) => setState(() => _pressed = true),
        onTapUp:     (_) { setState(() => _pressed = false); widget.onTap(); },
        onTapCancel: ()  => setState(() => _pressed = false),
        child: AnimatedScale(
          scale:    _pressed ? 0.95 : 1.0,
          duration: const Duration(milliseconds: 80),
          child: Container(
            decoration: BoxDecoration(
              color: AppTheme.surface,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(
                color: ch.isLive
                    ? AppTheme.live.withOpacity(0.45)
                    : AppTheme.border,
                width: ch.isLive ? 1.5 : 1,
              ),
              boxShadow: [
                BoxShadow(
                  color: ch.isLive
                      ? AppTheme.live.withOpacity(0.08)
                      : Colors.black.withOpacity(0.18),
                  blurRadius: 12, offset: const Offset(0, 4),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // ── Logo area ──────────────────────────────
                Expanded(
                  child: Stack(
                    children: [
                      Container(
                        width: double.infinity,
                        decoration: const BoxDecoration(
                          color: AppTheme.surfaceLight,
                          borderRadius: BorderRadius.vertical(
                              top: Radius.circular(15)),
                        ),
                        padding: const EdgeInsets.all(18),
                        child: CachedNetworkImage(
                          imageUrl: ch.logoUrl,
                          fit: BoxFit.contain,
                          placeholder: (_, __) => const SizedBox(),
                          errorWidget: (_, __, ___) => Center(
                            child: Container(
                              width: 44, height: 44,
                              decoration: BoxDecoration(
                                gradient: const LinearGradient(
                                    colors: [AppTheme.primary, AppTheme.primaryDark]),
                                borderRadius: BorderRadius.circular(10),
                              ),
                              alignment: Alignment.center,
                              child: Text(
                                ch.name.isNotEmpty ? ch.name[0] : '?',
                                style: const TextStyle(
                                    color: AppTheme.background,
                                    fontSize: 20, fontWeight: FontWeight.w900),
                              ),
                            ),
                          ),
                        ),
                      ),
                      if (ch.isLive)
                        const Positioned(top: 8, left: 8, child: LiveBadge()),
                      Positioned(
                        top: 8, right: 8,
                        child: _QualityChip(ch.quality),
                      ),
                      // Favourite button
                      Positioned(
                        bottom: 6, right: 6,
                        child: GestureDetector(
                          onTap: () => favProv.toggle(ch.id),
                          child: Container(
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                              color: AppTheme.background.withOpacity(0.65),
                              shape: BoxShape.circle,
                            ),
                            child: Icon(
                              isFav
                                  ? Icons.favorite_rounded
                                  : Icons.favorite_border_rounded,
                              color: isFav ? AppTheme.accent : AppTheme.textMuted,
                              size: 16,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                // ── Info area ─────────────────────────────
                Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(ch.name,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 13, fontWeight: FontWeight.w700)),
                      if (ch.currentProgram != null) ...[
                        const SizedBox(height: 2),
                        Text(ch.currentProgram!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: AppTheme.textMuted, fontSize: 11)),
                      ],
                      const SizedBox(height: 6),
                      Row(
                        children: [
                          Text(Helpers.countryFlag(ch.country),
                              style: const TextStyle(fontSize: 12)),
                          const Spacer(),
                          if (ch.viewers > 0) ...[
                            const Icon(Icons.remove_red_eye_outlined,
                                size: 10, color: AppTheme.textMuted),
                            const SizedBox(width: 3),
                            Text(Helpers.formatViewers(ch.viewers),
                                style: const TextStyle(
                                    color: AppTheme.textMuted, fontSize: 10)),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _QualityChip extends StatelessWidget {
  final String quality;
  const _QualityChip(this.quality);

  @override
  Widget build(BuildContext context) {
    final color = quality == '4K'
        ? AppTheme.gold
        : quality == 'FHD'
            ? AppTheme.primary
            : AppTheme.textMuted;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
      decoration: BoxDecoration(
        color: AppTheme.background.withOpacity(0.7),
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: color.withOpacity(0.5)),
      ),
      child: Text(quality,
          style: TextStyle(
              color: color, fontSize: 9,
              fontWeight: FontWeight.w800, letterSpacing: 0.4)),
    );
  }
}
