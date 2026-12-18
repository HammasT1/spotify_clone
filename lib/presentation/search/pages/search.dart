import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify_app/common/helpers/format_duration.dart';
import 'package:spotify_app/core/configs/theme/app_colors.dart';
import 'package:spotify_app/domain/entities/song/song.dart';
import 'package:spotify_app/presentation/home/bloc/play_list_cubit.dart';
import 'package:spotify_app/presentation/home/bloc/songs_state.dart';
import 'package:spotify_app/presentation/home/widgets/song_cover.dart';
import 'package:spotify_app/presentation/song_player/pages/song_player.dart';

/// Search tab: filters all songs by title or artist as you type.
class SearchPage extends StatefulWidget {
  const SearchPage({super.key});

  @override
  State<SearchPage> createState() => _SearchPageState();
}

class _SearchPageState extends State<SearchPage> {
  final _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  List<SongEntity> _filter(List<SongEntity> songs) {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return songs;
    return songs
        .where((s) =>
            s.title.toLowerCase().contains(q) ||
            s.artist.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: const Text('Search', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            child: TextField(
              controller: _controller,
              onChanged: (v) => setState(() => _query = v),
              textInputAction: TextInputAction.search,
              decoration: InputDecoration(
                hintText: 'Songs or artists',
                prefixIcon: const Icon(Icons.search_rounded),
                contentPadding: const EdgeInsets.symmetric(vertical: 14),
                suffixIcon: _query.isEmpty
                    ? null
                    : IconButton(
                        icon: const Icon(Icons.close_rounded),
                        onPressed: () {
                          _controller.clear();
                          setState(() => _query = '');
                        },
                      ),
              ).applyDefaults(Theme.of(context).inputDecorationTheme),
            ),
          ),
          Expanded(
            child: BlocBuilder<PlayListCubit, SongsState>(
              builder: (context, state) {
                if (state is SongsLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is SongsLoadFailure) {
                  return Center(child: Text(state.message));
                }
                final results = _filter((state as SongsLoaded).songs);
                if (results.isEmpty) {
                  return Center(
                    child: Text(
                      'No songs match "${_query.trim()}".',
                      style: const TextStyle(color: AppColors.grey),
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  itemCount: results.length,
                  itemBuilder: (context, index) {
                    final song = results[index];
                    return ListTile(
                      onTap: () => openSongPlayer(context, results, index),
                      leading: SongCover(
                        url: song.coverUrl,
                        width: 48,
                        height: 48,
                        radius: 8,
                      ),
                      title: Text(
                        song.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        song.artist,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      trailing: Text(formatDuration(song.duration)),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
