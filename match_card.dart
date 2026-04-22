import 'package:flutter/material.dart';
import '../models/match.dart';
import '../theme/app_theme.dart';
import '../utils/helpers.dart';

class MatchCard extends StatelessWidget {
  final MatchModel match;
  final VoidCallback? onWatch;

  const MatchCard({super.key, required this.match, this.onWatch});

  @override
  Widget build(BuildContext context) {
    final live = match.isLive;
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: AppTheme.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: live ? AppTheme.live.withOpacity(0.4) : AppTheme.border,
          width: live ? 1.5 : 1,
        ),
        boxShadow: [
          BoxShadow(
            color: live
                ? AppTheme.live.withOpacity(0.07)
                : Colors.black.withOpacity(0.1),
            blurRadius: 12, offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // competition + time/live
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _Pill(match.competition, AppTheme.primary),
                live
                    ? _Pill('● LIVE', AppTheme.live, solid: true)
                    : Text(match.kickoffTime,
                        style: const TextStyle(
                            color: AppTheme.textSecondary,
                            fontSize: 13, fontWeight: FontWeight.w600)),
              ],
            ),
            const SizedBox(height: 14),
            // teams
            Row(
              children: [
                Expanded(child: _Team(
                    name: match.homeTeam, flag: Helpers.countryFlag(match.homeCountry))),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
                  decoration: BoxDecoration(
                    color: live
                        ? AppTheme.live.withOpacity(0.1)
                        : AppTheme.surfaceLight,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(
                        color: live
                            ? AppTheme.live.withOpacity(0.35)
                            : AppTheme.border),
                  ),
                  child: Text(
                    live ? (match.score ?? 'VS') : 'VS',
                    style: TextStyle(
                      color: live ? AppTheme.live : AppTheme.textMuted,
                      fontSize: live ? 20 : 14,
                      fontWeight: FontWeight.w900, letterSpacing: 1,
                    ),
                  ),
                ),
                Expanded(child: _Team(
                    name: match.awayTeam, flag: Helpers.countryFlag(match.awayCountry))),
              ],
            ),
            const SizedBox(height: 12),
            // action button
            SizedBox(
              width: double.infinity,
              child: OutlinedButton.icon(
                onPressed: onWatch,
                style: OutlinedButton.styleFrom(
                  foregroundColor: live ? AppTheme.live : AppTheme.primary,
                  side: BorderSide(
                    color: live
                        ? AppTheme.live.withOpacity(0.55)
                        : AppTheme.primary.withOpacity(0.55),
                  ),
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10)),
                  padding: const EdgeInsets.symmetric(vertical: 10),
                ),
                icon: Icon(
                  live ? Icons.play_circle_filled_rounded : Icons.notifications_outlined,
                  size: 16,
                ),
                label: Text(live ? 'شاهد الآن' : 'تذكيرني'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Team extends StatelessWidget {
  final String name, flag;
  const _Team({required this.name, required this.flag});
  @override
  Widget build(BuildContext context) => Column(
    children: [
      Text(flag, style: const TextStyle(fontSize: 30)),
      const SizedBox(height: 6),
      Text(name,
          textAlign: TextAlign.center, maxLines: 2,
          style: const TextStyle(
              color: AppTheme.textPrimary,
              fontSize: 13, fontWeight: FontWeight.w700)),
    ],
  );
}

class _Pill extends StatelessWidget {
  final String text;
  final Color  color;
  final bool   solid;
  const _Pill(this.text, this.color, {this.solid = false});
  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
    decoration: BoxDecoration(
      color: solid ? color : color.withOpacity(0.12),
      borderRadius: BorderRadius.circular(8),
    ),
    child: Text(text,
        style: TextStyle(
            color: solid ? Colors.white : color,
            fontSize: 11, fontWeight: FontWeight.w800,
            letterSpacing: 0.4)),
  );
}
