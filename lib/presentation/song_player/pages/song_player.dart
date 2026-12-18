import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/helpers/format_duration.dart';
import 'package:spotify_app/common/helpers/is_dark_mode.dart';
import 'package:spotify_app/common/widgets/appbar/app_bar.dart';
import 'package:spotify_app/core/configs/theme/app_colors.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/presentation/home/widgets/song_cover.dart';
import 'package:spotify_app/presentation/song_player/bloc/song_player_cubit.dart';
import 'package:spotify_app/presentation/song_player/bloc/song_player_state.dart';

/// Starts playing songs[index] (with [songs] as the queue) and opens the
/// full player page.
void openSongPlayer(BuildContext context, List<SongEntity> songs, int index) {
  context.read<SongPlayerCubit>().playSongs(songs, index);
  Navigator.push(
    context,
    MaterialPageRoute(builder: (_) => const SongPlayerPage()),
  );
}

/// Full-screen player. It reads the app-wide [SongPlayerCubit], so closing
/// this page doesn't stop the music.
class SongPlayerPage extends StatelessWidget {
  const SongPlayerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const BasicAppbar(
        title: Text(
          'Now Playing',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
      ),
      body: BlocBuilder<SongPlayerCubit, SongPlayerState>(
        builder: (context, state) {
          final song = state.song;
          if (song == null) {
            return const Center(child: Text('Nothing is playing.'));
          }
          return SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
              child: Column(
                children: [
                  Expanded(
                    child: Center(
                      child: AspectRatio(
                        aspectRatio: 1,
                        child: SongCover(
                          url: song.coverUrl,
                          width: double.infinity,
                          height: double.infinity,
                          radius: 30,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  _SongInfo(song: song),
                  const SizedBox(height: 16),
                  _ProgressBar(state: state),
                  if (state.error != null) ...[
                    const SizedBox(height: 8),
                    Text(
                      state.error!,
                      style: const TextStyle(color: Colors.redAccent),
                    ),
                  ],
                  const SizedBox(height: 16),
                  _Controls(state: state),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SongInfo extends StatelessWidget {
  final SongEntity song;
  const _SongInfo({required this.song});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                song.title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 22),
              ),
              const SizedBox(height: 5),
              Text(
                song.artist,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 15),
              ),
            ],
          ),
        ),
        const Icon(Icons.favorite_outline_rounded, size: 30, color: AppColors.darkGrey),
      ],
    );
  }
}

/// Seek bar. Keeps its own value while the user drags, so the thumb doesn't
/// jump back to the playing position until the drag ends.
class _ProgressBar extends StatefulWidget {
  final SongPlayerState state;
  const _ProgressBar({required this.state});

  @override
  State<_ProgressBar> createState() => _ProgressBarState();
}

class _ProgressBarState extends State<_ProgressBar> {
  double? _dragSeconds;

  @override
  Widget build(BuildContext context) {
    final total = widget.state.duration.inMilliseconds / 1000;
    final current = (_dragSeconds ??
            widget.state.position.inMilliseconds / 1000)
        .clamp(0.0, total > 0 ? total : 0.0)
        .toDouble();

    return Column(
      children: [
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            trackHeight: 4,
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 7),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 14),
          ),
          child: Slider(
            value: current,
            max: total > 0 ? total : 1,
            activeColor: AppColors.primary,
            inactiveColor: context.isDarkMode
                ? AppColors.darkGrey
                : const Color(0xffDCDCDC),
            onChanged: total > 0
                ? (v) => setState(() => _dragSeconds = v)
                : null,
            onChangeEnd: (v) {
              context.read<SongPlayerCubit>().seek(
                Duration(milliseconds: (v * 1000).round()),
              );
              setState(() => _dragSeconds = null);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(formatDuration(current)),
              Text(formatDuration(total)),
            ],
          ),
        ),
      ],
    );
  }
}

class _Controls extends StatelessWidget {
  final SongPlayerState state;
  const _Controls({required this.state});

  @override
  Widget build(BuildContext context) {
    final cubit = context.read<SongPlayerCubit>();
    final iconColor = context.isDarkMode ? Colors.white : Colors.black;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        IconButton(
          iconSize: 40,
          color: iconColor,
          onPressed: cubit.previous,
          icon: const Icon(Icons.skip_previous_rounded),
        ),
        GestureDetector(
          onTap: cubit.togglePlay,
          child: Container(
            height: 72,
            width: 72,
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.primary,
            ),
            child: state.isLoading
                ? const Padding(
                    padding: EdgeInsets.all(22),
                    child: CircularProgressIndicator(
                      strokeWidth: 3,
                      color: Colors.white,
                    ),
                  )
                : Icon(
                    state.isPlaying
                        ? Icons.pause_rounded
                        : Icons.play_arrow_rounded,
                    size: 40,
                    color: Colors.white,
                  ),
          ),
        ),
        IconButton(
          iconSize: 40,
          color: iconColor,
          onPressed: state.hasNext ? cubit.next : null,
          icon: const Icon(Icons.skip_next_rounded),
        ),
      ],
    );
  }
}
