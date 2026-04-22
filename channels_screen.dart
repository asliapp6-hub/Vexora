import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../providers/channel_provider.dart';
import '../providers/favorites_provider.dart';
import '../theme/app_theme.dart';
import '../utils/constants.dart';
import '../widgets/channel_card.dart';
import '../widgets/shimmer_card.dart';
import '../widgets/live_badge.dart';
import 'player_screen.dart';

class ChannelsScreen extends StatelessWidget {
  const ChannelsScreen({super.key});

  static const _cats = [
    (AppConstants.catAll,        'الكل',        '🌐'),
    (AppConstants.catFootball,   'كرة القدم',   '⚽'),
    (AppConstants.catSports,     'رياضة عامة',  '🏅'),
    (AppConstants.catBasketball, 'كرة السلة',   '🏀'),
    (AppConstants.catTennis,     'تنس',          '🎾'),
    (AppConstants.catMotorsport, 'موتورسبورت',  '🏎️'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.background,
      body: Consumer<ChannelProvider>(
        builder: (_, prov, __) => CustomScrollView(
          slivers: [
            _appBar(),
            if (prov.liveChannels.isNotEmpty)
              SliverToBoxAdapter(child: _LiveBanner(prov)),
            SliverToBoxAdapter(child: _CategoryRow(prov)),
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Text('القنوات المتاحة',
                        style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 16, fontWeight: FontWeight.w700)),
                    _Pill('${prov.channels.length} قناة'),
                  ],
                ),
              ),
            ),
            prov.state == LoadState.loading
                ? const SliverToBoxAdapter(child: ShimmerGrid())
                : SliverPadding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                    sliver: SliverGrid(
                      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, childAspectRatio: 0.85,
                        crossAxisSpacing: 12, mainAxisSpacing: 12,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (ctx, i) {
                          final ch = prov.channels[i];
                          return ChannelCard(
                            channel: ch,
                            onTap:   () => Navigator.push(ctx,
                                MaterialPageRoute(
                                    builder: (_) => PlayerScreen(channel: ch))),
                            animDelay: Duration(milliseconds: i * 45),
                          );
                        },
                        childCount: prov.channels.length,
                      ),
                    ),
                  ),
          ],
        ),
      ),
    );
  }

  SliverAppBar _appBar() => SliverAppBar(
    floating: true,
    backgroundColor: AppTheme.background,
    title: Row(
      children: [
        Container(
          width: 30, height: 30,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: const LinearGradient(
                colors: [AppTheme.primary, AppTheme.primaryDark]),
            boxShadow: [BoxShadow(
                color: AppTheme.primary.withOpacity(0.4), blurRadius: 10)],
          ),
          child: const Icon(Icons.play_circle_filled_rounded,
              color: AppTheme.background, size: 18),
        ),
        const SizedBox(width: 10),
        ShaderMask(
          shaderCallback: (b) => const LinearGradient(
              colors: [AppTheme.primary, Colors.white]).createShader(b),
          child: const Text('VEXORA',
              style: TextStyle(
                  fontSize: 22, fontWeight: FontWeight.w900,
                  letterSpacing: 4, color: Colors.white)),
        ),
      ],
    ),
    actions: [
      Padding(
        padding: const EdgeInsets.only(right: 16),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: AppTheme.live.withOpacity(0.12),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.live.withOpacity(0.4)),
          ),
          child: const Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              LiveBadge(),
            ],
          ),
        ),
      ),
    ],
  );
}

// ── Live banner ────────────────────────────────────────────────────────

class _LiveBanner extends StatelessWidget {
  final ChannelProvider prov;
  const _LiveBanner(this.prov);

  @override
  Widget build(BuildContext context) {
    final lives = prov.liveChannels;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 10),
          child: Row(
            children: [
              Container(width: 7, height: 7,
                  decoration: const BoxDecoration(
                      shape: BoxShape.circle, color: AppTheme.live)),
              const SizedBox(width: 8),
              const Text('يُبث الآن',
                  style: TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(width: 8),
              _Pill('${lives.length}', color: AppTheme.live),
            ],
          ),
        ),
        SizedBox(
          height: 112,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            itemCount: lives.length,
            itemBuilder: (ctx, i) => _LiveItem(
              channel: lives[i],
              onTap: () => Navigator.push(ctx,
                  MaterialPageRoute(
                      builder: (_) => PlayerScreen(channel: lives[i]))),
            ),
          ),
        ),
      ],
    );
  }
}

class _LiveItem extends StatelessWidget {
  final dynamic channel;
  final VoidCallback onTap;
  const _LiveItem({required this.channel, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 175,
        margin: const EdgeInsets.only(right: 10),
        padding: const EdgeInsets.all(12),
        decoration: BoxDecoration(
          color: AppTheme.surfaceLight,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: AppTheme.live.withOpacity(0.3)),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 34, height: 34,
                  decoration: BoxDecoration(
                    color: AppTheme.background,
                    borderRadius: BorderRadius.circular(8),
                  ),
                  padding: const EdgeInsets.all(4),
                  child: CachedNetworkImage(
                    imageUrl: channel.logoUrl,
                    fit: BoxFit.contain,
                    errorWidget: (_, __, ___) => const Icon(
                        Icons.tv_rounded, color: AppTheme.primary, size: 18),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(channel.name,
                      maxLines: 1, overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 12, fontWeight: FontWeight.w700)),
                ),
              ],
            ),
            const Spacer(),
            const LiveBadge(),
            const SizedBox(height: 4),
            if (channel.currentProgram != null)
              Text(channel.currentProgram!,
                  maxLines: 1, overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                      color: AppTheme.textSecondary, fontSize: 11)),
          ],
        ),
      ),
    );
  }
}

// ── Category row ─────────────────────────────────────────────────────

class _CategoryRow extends StatelessWidget {
  final ChannelProvider prov;
  const _CategoryRow(this.prov);

  static const _cats = ChannelsScreen._cats;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 46,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _cats.length,
        itemBuilder: (_, i) {
          final (id, label, icon) = _cats[i];
          final sel = prov.category == id;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: GestureDetector(
              onTap: () => context.read<ChannelProvider>().setCategory(id),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
                decoration: BoxDecoration(
                  color: sel ? AppTheme.primary : AppTheme.surface,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                      color: sel ? AppTheme.primary : AppTheme.border),
                  boxShadow: sel
                      ? [BoxShadow(
                          color: AppTheme.primary.withOpacity(0.3),
                          blurRadius: 8)]
                      : null,
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(icon, style: const TextStyle(fontSize: 13)),
                    const SizedBox(width: 6),
                    Text(label,
                        style: TextStyle(
                            color: sel
                                ? AppTheme.background
                                : AppTheme.textSecondary,
                            fontSize: 13,
                            fontWeight: sel
                                ? FontWeight.w700
                                : FontWeight.w500)),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}

// ── Small helpers ─────────────────────────────────────────────────────

class _Pill extends StatelessWidget {
  final String text;
  final Color color;
  const _Pill(this.text, {this.color = AppTheme.textMuted});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 3),
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(text,
        style: TextStyle(
            color: color, fontSize: 11, fontWeight: FontWeight.w600)),
  );
}
