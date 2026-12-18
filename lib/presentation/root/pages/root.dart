import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:spotify_app/common/helpers/is_dark_mode.dart';
import 'package:spotify_app/core/configs/assets/app_vectors.dart';
import 'package:spotify_app/core/configs/theme/app_colors.dart';
import 'package:spotify_app/presentation/home/bloc/news_songs_cubit.dart';
import 'package:spotify_app/presentation/home/bloc/play_list_cubit.dart';
import 'package:spotify_app/presentation/home/widgets/news_songs.dart';
import 'package:spotify_app/presentation/home/widgets/play_list.dart';
import 'package:spotify_app/presentation/song_player/widgets/mini_player.dart';

class RootPage extends StatelessWidget {
  const RootPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NewsSongsCubit()..getNewsSongs()),
        BlocProvider(create: (_) => PlayListCubit()..getPlayList()),
      ],
      child: Builder(
        builder: (context) => Scaffold(
          bottomNavigationBar: const MiniPlayer(),
          appBar: AppBar(
            backgroundColor: Colors.transparent,
            elevation: 0,
            centerTitle: true,
            automaticallyImplyLeading: false,
            title: SvgPicture.asset(AppVectors.spotifyLogo, height: 40, width: 40),
          ),
          body: RefreshIndicator(
            onRefresh: () => Future.wait([
              context.read<NewsSongsCubit>().getNewsSongs(),
              context.read<PlayListCubit>().getPlayList(),
            ]),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _homeTopCard(context),
                  _sectionTitle('New Releases'),
                  const NewsSongs(),
                  const PlayList(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _homeTopCard(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.all(24),
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(30),
        color: AppColors.primary,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Welcome back',
            style: TextStyle(
              fontSize: 14,
              color: context.isDarkMode ? Colors.white70 : Colors.white,
            ),
          ),
          const SizedBox(height: 6),
          const Text(
            'Discover new music',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
      child: Text(
        title,
        style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
      ),
    );
  }
}
