import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/channel_provider.dart';
import '../theme/app_theme.dart';
import '../widgets/channel_card.dart';
import 'player_screen.dart';

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _ctrl = TextEditingController();

  @override
  void dispose() { _ctrl.dispose(); super.dispose(); }

  @override
  Widget build(BuildContext context) {
    final prov    = context.watch<ChannelProvider>();
    final results = prov.channels;
    final hasQuery = _ctrl.text.isNotEmpty;

    return Scaffold(
      backgroundColor: AppTheme.background,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ── Header + search field ────────────────────
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('البحث',
                      style: TextStyle(
                          color: AppTheme.textPrimary,
                          fontSize: 26, fontWeight: FontWeight.w900,
                          letterSpacing: 1)),
                  const SizedBox(height: 16),
                  TextField(
                    controller: _ctrl,
                    textDirection: TextDirection.rtl,
                    onChanged: (q) {
                      setState(() {});
                      context.read<ChannelProvider>().setSearch(q);
                    },
                    style: const TextStyle(
                        color: AppTheme.textPrimary, fontSize: 14),
                    decoration: InputDecoration(
                      hintText: 'ابحث عن قناة أو برنامج...',
                      prefixIcon: const Icon(Icons.search_rounded),
                      suffixIcon: hasQuery
                          ? IconButton(
                              icon: const Icon(Icons.clear_rounded),
                              onPressed: () {
                                _ctrl.clear();
                                setState(() {});
                                context.read<ChannelProvider>().clearSearch();
                              },
                            )
                          : null,
                    ),
                  ),
                ],
              ),
            ),

            // ── Results ──────────────────────────────────
            Expanded(
              child: hasQuery
                  ? results.isEmpty
                      ? _noResults()
                      : _grid(context, results)
                  : _suggestions(context, prov),
            ),
          ],
        ),
      ),
    );
  }

  Widget _grid(BuildContext context, List channels) => Column(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Padding(
        padding: const EdgeInsets.fromLTRB(20, 0, 20, 10),
        child: Text('${channels.length} نتيجة',
            style: const TextStyle(
                color: AppTheme.textMuted, fontSize: 13)),
      ),
      Expanded(
        child: GridView.builder(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 100),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2, childAspectRatio: 0.85,
            crossAxisSpacing: 12, mainAxisSpacing: 12,
          ),
          itemCount: channels.length,
          itemBuilder: (ctx, i) {
            final ch = channels[i];
            return ChannelCard(
              channel:  ch,
              onTap:    () => Navigator.push(ctx,
                  MaterialPageRoute(
                      builder: (_) => PlayerScreen(channel: ch))),
              animDelay: Duration(milliseconds: i * 45),
            );
          },
        ),
      ),
    ],
  );

  Widget _noResults() => Center(
    child: Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.search_off_rounded,
            color: AppTheme.textMuted, size: 56),
        const SizedBox(height: 16),
        const Text('لا توجد نتائج',
            style: TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 6),
        Text('لم نجد نتائج لـ "${_ctrl.text}"',
            style: const TextStyle(
                color: AppTheme.textMuted, fontSize: 13)),
      ],
    ),
  );

  Widget _suggestions(BuildContext context, ChannelProvider prov) {
    final popular = prov.liveChannels.take(6).toList();
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 0, 20, 100),
      children: [
        const Text('القنوات الحية الآن',
            style: TextStyle(
                color: AppTheme.textSecondary,
                fontSize: 14, fontWeight: FontWeight.w600,
                letterSpacing: 0.5)),
        const SizedBox(height: 12),
        ...popular.map((ch) => _SuggestionTile(
              channel: ch,
              onTap: () => Navigator.push(context,
                  MaterialPageRoute(
                      builder: (_) => PlayerScreen(channel: ch))),
            )),
      ],
    );
  }
}

class _SuggestionTile extends StatelessWidget {
  final dynamic channel;
  final VoidCallback onTap;
  const _SuggestionTile({required this.channel, required this.onTap});

  @override
  Widget build(BuildContext context) => GestureDetector(
    onTap: onTap,
    child: Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppTheme.border),
      ),
      child: Row(
        children: [
          Container(
            width: 42, height: 42,
            decoration: BoxDecoration(
              color: AppTheme.surfaceLight,
              borderRadius: BorderRadius.circular(10),
            ),
            padding: const EdgeInsets.all(6),
            child: Image.network(channel.logoUrl, fit: BoxFit.contain,
                errorBuilder: (_, __, ___) =>
                    const Icon(Icons.tv_rounded,
                        color: AppTheme.primary, size: 22)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(channel.name,
                    style: const TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 14, fontWeight: FontWeight.w700)),
                if (channel.currentProgram != null)
                  Text(channel.currentProgram!,
                      style: const TextStyle(
                          color: AppTheme.textMuted, fontSize: 12)),
              ],
            ),
          ),
          if (channel.isLive)
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
              decoration: BoxDecoration(
                color: AppTheme.live.withOpacity(0.12),
                borderRadius: BorderRadius.circular(6),
              ),
              child: const Text('LIVE',
                  style: TextStyle(
                      color: AppTheme.live, fontSize: 10,
                      fontWeight: FontWeight.w900)),
            )
          else
            const Icon(Icons.arrow_forward_ios_rounded,
                color: AppTheme.textMuted, size: 14),
        ],
      ),
    ),
  );
}
