import 'package:flutter/material.dart';
import '../theme/app_theme.dart';
import 'channels_screen.dart';
import 'matches_screen.dart';
import 'favorites_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _idx = 0;

  static const _screens = [
    ChannelsScreen(),
    MatchesScreen(),
    FavoritesScreen(),
    SearchScreen(),
  ];

  static const _items = [
    BottomNavigationBarItem(icon: Icon(Icons.live_tv_rounded),    label: 'القنوات'),
    BottomNavigationBarItem(icon: Icon(Icons.sports_soccer_rounded), label: 'المباريات'),
    BottomNavigationBarItem(icon: Icon(Icons.favorite_rounded),   label: 'المفضلة'),
    BottomNavigationBarItem(icon: Icon(Icons.search_rounded),     label: 'البحث'),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(index: _idx, children: _screens),
      bottomNavigationBar: _buildNav(),
    );
  }

  Widget _buildNav() {
    return Container(
      decoration: const BoxDecoration(
        color: AppTheme.surface,
        border: Border(top: BorderSide(color: AppTheme.border, width: 0.5)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 6),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(_items.length, (i) {
              final sel = _idx == i;
              return GestureDetector(
                onTap: () => setState(() => _idx = i),
                behavior: HitTestBehavior.opaque,
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
                  decoration: BoxDecoration(
                    color: sel
                        ? AppTheme.primary.withOpacity(0.1)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(_navIcon(i),
                          color: sel ? AppTheme.primary : AppTheme.textMuted,
                          size: 22),
                      const SizedBox(height: 4),
                      Text(_items[i].label!,
                          style: TextStyle(
                              color: sel ? AppTheme.primary : AppTheme.textMuted,
                              fontSize: 10,
                              fontWeight: sel
                                  ? FontWeight.w700
                                  : FontWeight.w400)),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }

  IconData _navIcon(int i) => const [
    Icons.live_tv_rounded,
    Icons.sports_soccer_rounded,
    Icons.favorite_rounded,
    Icons.search_rounded,
  ][i];
}
