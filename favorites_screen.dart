import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/favorites_provider.dart';
import '../services/channel_service.dart';
import '../theme/app_theme.dart';
import '../widgets/channel_card.dart';
import 'player_screen.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final favIds   = context.watch<FavoritesProvider>().ids;
    final all      = ChannelService.instance.getAll();
    final channels = all.where((c) => favIds.contains(c.id)).toList();

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: CustomScrollView(
          slivers: [
            // ── Header ──────────────────────────────────
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Row(
                  children: [
                    const Text('المفضلة',
                        style: TextStyle(
                            color: AppTheme.textPrimary,
                            fontSize: 26, fontWeight: FontWeight.w900,
                            letterSpacing: 1)),
                    const SizedBox(width: 10),
                    const Icon(Icons.favorite_rounded,
                        color: AppTheme.accent, size: 22),
                    const Spacer(),
                    if (channels.isNotEmpty)
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 10, vertical: 3),
                        decoration: BoxDecoration(
                          color: AppTheme.accent.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text('${channels.length}',
                            style: const TextStyle(
                                color: AppTheme.accent,
                                fontSize: 12,
                                fontWeight: FontWeight.w700)),
                      ),
                  ],
                ),
              ),
            ),

            // ── Empty state ──────────────────────────────
            if (channels.isEmpty)
              SliverFillRemaining(
                child: Center(
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.all(24),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: AppTheme.accent.withOpacity(0.08),
                        ),
                        child: const Icon(Icons.favorite_border_rounded,
                            color: AppTheme.accent, size: 52),
                      ),
                      const SizedBox(height: 20),
                      const Text('لا توجد قنوات مفضلة',
                          style: TextStyle(
                              color: AppTheme.textPrimary,
                              fontSize: 18, fontWeight: FontWeight.w700)),
                      const SizedBox(height: 8),
                      const Text(
                          'اضغط ❤️ على أي قناة لإضافتها هنا',
                          style: TextStyle(
                              color: AppTheme.textMuted, fontSize: 13)),
                    ],
                  ),
                ),
              )
            else
              SliverPadding(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
                sliver: SliverGrid(
                  gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                    crossAxisCount: 2,
                    childAspectRatio: 0.85,
                    crossAxisSpacing: 12,
                    mainAxisSpacing: 12,
                  ),
                  delegate: SliverChildBuilderDelegate(
                    (ctx, i) {
                      final ch = channels[i];
                      return ChannelCard(
                        channel:  ch,
                        onTap:    () => Navigator.push(ctx,
                            MaterialPageRoute(
                                builder: (_) => PlayerScreen(channel: ch))),
                        animDelay: Duration(milliseconds: i * 45),
                      );
                    },
                    childCount: channels.length,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
