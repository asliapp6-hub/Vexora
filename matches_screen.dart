import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/channel_provider.dart';
import '../services/channel_service.dart';
import '../theme/app_theme.dart';
import '../widgets/match_card.dart';
import 'player_screen.dart';

class MatchesScreen extends StatelessWidget {
  const MatchesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final matches = context.watch<ChannelProvider>().matches;
    final live     = matches.where((m) => m.isLive).toList();
    final upcoming = matches.where((m) => !m.isLive).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 6),
                child: Row(
                  children: [
                    const Text('المباريات',
                        style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 26, fontWeight: FontWeight.w900,
                            letterSpacing: 1)),
                    const Spacer(),
                    _Pill('اليوم', AppTheme.primary),
                  ],
                ),
              ),
            ),

            // ── Live matches ─────────────────────────────
            if (live.isNotEmpty) ...[
              _sectionHeader('مباريات حية 🔴', live.length),
              SliverPadding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                sliver: SliverList(
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) => MatchCard(
                      match: live[i],
                      onWatch: () => _watch(ctx, live[i].channelId),
                    ),
                    childCount: live.length,
                  ),
                ),
              ),
            ],

            // ── Upcoming ─────────────────────────────────
            _sectionHeader('مباريات قادمة', upcoming.length),
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate(
                  (ctx, i) => MatchCard(
                    match: upcoming[i],
                    onWatch: () => _watch(ctx, upcoming[i].channelId),
                  ),
                  childCount: upcoming.length,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  SliverToBoxAdapter _sectionHeader(String title, int count) =>
      SliverToBoxAdapter(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 10),
          child: Row(
            children: [
              Text(title,
                  style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 16, fontWeight: FontWeight.w700)),
              const SizedBox(width: 8),
              _Pill('$count', AppTheme.primary),
            ],
          ),
        ),
      );

  void _watch(BuildContext ctx, String? channelId) {
    if (channelId == null) return;
    final ch = ChannelService.instance.byId(channelId);
    if (ch == null) return;
    Navigator.push(ctx,
        MaterialPageRoute(builder: (_) => PlayerScreen(channel: ch)));
  }
}

class _Pill extends StatelessWidget {
  final String text; final Color color;
  const _Pill(this.text, this.color);
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
    decoration: BoxDecoration(
      color: color.withOpacity(0.1),
      borderRadius: BorderRadius.circular(20),
      border: Border.all(color: color.withOpacity(0.3)),
    ),
    child: Text(text,
        style: TextStyle(color: color,
            fontSize: 12, fontWeight: FontWeight.w700)),
  );
}
