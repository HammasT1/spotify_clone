import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/helpers/is_dark_mode.dart';
import 'package:spotify_app/core/configs/theme/app_colors.dart';
import 'package:spotify_app/presentation/home/bloc/news_songs_cubit.dart';
import 'package:spotify_app/presentation/home/bloc/play_list_cubit.dart';
import 'package:spotify_app/presentation/home/pages/home.dart';
import 'package:spotify_app/presentation/library/pages/library.dart';
import 'package:spotify_app/presentation/premium/pages/premium.dart';
import 'package:spotify_app/presentation/profile/pages/profile.dart';
import 'package:spotify_app/presentation/search/pages/search.dart';
import 'package:spotify_app/presentation/song_player/widgets/mini_player.dart';

/// Main screen after sign-in: five tabs, with the mini player sitting just
/// above the bottom navigation bar.
class RootPage extends StatefulWidget {
  const RootPage({super.key});

  @override
  State<RootPage> createState() => _RootPageState();
}

class _RootPageState extends State<RootPage> {
  int _currentIndex = 0;

  // IndexedStack keeps every tab alive, so scroll position and search text
  // survive switching tabs.
  static const _tabs = [
    HomePage(),
    SearchPage(),
    LibraryPage(),
    PremiumPage(),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NewsSongsCubit()..getNewsSongs()),
        BlocProvider(create: (_) => PlayListCubit()..getPlayList()),
      ],
      child: Scaffold(
        body: IndexedStack(index: _currentIndex, children: _tabs),
        bottomNavigationBar: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const MiniPlayer(),
            NavigationBarTheme(
              data: NavigationBarThemeData(
                indicatorColor: AppColors.primary.withValues(alpha: 0.2),
                labelTextStyle: WidgetStateProperty.resolveWith(
                  (states) => TextStyle(
                    fontSize: 12,
                    fontWeight: states.contains(WidgetState.selected)
                        ? FontWeight.bold
                        : FontWeight.w500,
                  ),
                ),
              ),
              child: NavigationBar(
                height: 68,
                backgroundColor: context.isDarkMode
                    ? AppColors.darkBackground
                    : AppColors.lightBackground,
                selectedIndex: _currentIndex,
                onDestinationSelected: (i) => setState(() => _currentIndex = i),
                destinations: const [
                  NavigationDestination(
                    icon: Icon(Icons.home_outlined),
                    selectedIcon: Icon(Icons.home_rounded, color: AppColors.primary),
                    label: 'Home',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.search_rounded),
                    selectedIcon: Icon(Icons.search_rounded, color: AppColors.primary),
                    label: 'Search',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.library_music_outlined),
                    selectedIcon: Icon(Icons.library_music_rounded, color: AppColors.primary),
                    label: 'Library',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.workspace_premium_outlined),
                    selectedIcon: Icon(Icons.workspace_premium_rounded, color: AppColors.primary),
                    label: 'Premium',
                  ),
                  NavigationDestination(
                    icon: Icon(Icons.person_outline_rounded),
                    selectedIcon: Icon(Icons.person_rounded, color: AppColors.primary),
                    label: 'Profile',
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
