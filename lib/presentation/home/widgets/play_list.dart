import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/helpers/format_duration.dart';
import 'package:spotify_app/common/helpers/is_dark_mode.dart';
import 'package:spotify_app/core/configs/theme/app_colors.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/presentation/home/bloc/play_list_cubit.dart';
import 'package:spotify_app/presentation/home/bloc/songs_state.dart';
import 'package:spotify_app/presentation/song_player/pages/song_player.dart';

/// Vertical list of every song, used as the "Playlist" section on Home.
class PlayList extends StatelessWidget {
  const PlayList({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<PlayListCubit, SongsState>(
      builder: (context, state) {
        if (state is SongsLoading) {
          return const Padding(
            padding: EdgeInsets.all(30),
            child: Center(child: CircularProgressIndicator()),
          );
        }
        if (state is SongsLoadFailure) {
          return Padding(
            padding: const EdgeInsets.all(30),
            child: Column(
              children: [
                Text(state.message, textAlign: TextAlign.center),
                TextButton(
                  onPressed: () => context.read<PlayListCubit>().getPlayList(),
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        final songs = (state as SongsLoaded).songs;
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
          child: Column(
            children: [
              const Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Playlist',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  Text(
                    'See More',
                    style: TextStyle(
                      fontWeight: FontWeight.w400,
                      fontSize: 12,
                      color: Color(0xffC6C6C6),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              if (songs.isEmpty)
                const Text('No songs yet.')
              else
                ListView.separated(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: songs.length,
                  separatorBuilder: (_, __) => const SizedBox(height: 20),
                  itemBuilder: (context, index) => InkWell(
                    borderRadius: BorderRadius.circular(12),
                    onTap: () => Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) =>
                            SongPlayerPage(songs: songs, startIndex: index),
                      ),
                    ),
                    child: _PlayListTile(song: songs[index]),
                  ),
                ),
            ],
          ),
        );
      },
    );
  }
}

class _PlayListTile extends StatelessWidget {
  final SongEntity song;
  const _PlayListTile({required this.song});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          height: 45,
          width: 45,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: context.isDarkMode
                ? AppColors.darkGrey
                : const Color(0xffE6E6E6),
          ),
          child: Icon(
            Icons.play_arrow_rounded,
            color: context.isDarkMode
                ? const Color(0xff959595)
                : const Color(0xff555555),
          ),
        ),
        const SizedBox(width: 20),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                song.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
              ),
              const SizedBox(height: 5),
              Text(
                song.artist,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 12),
              ),
            ],
          ),
        ),
        const SizedBox(width: 10),
        Text(formatDuration(song.duration)),
        const SizedBox(width: 20),
        const Icon(Icons.favorite_rounded, color: AppColors.darkGrey, size: 22),
      ],
    );
  }
}
