import 'package:flutter/material.dart';
import 'package:spotify_app/common/helpers/is_dark_mode.dart';
import 'package:spotify_app/core/configs/theme/app_colors.dart';

/// Cover image from a local asset path (e.g. assets/covers/x.jpg) or a URL, with a music-note placeholder while
/// loading or when the URL is missing or broken.
class SongCover extends StatelessWidget {
  final String url;
  final double? width;
  final double? height;
  final double radius;

  const SongCover({
    super.key,
    required this.url,
    this.width,
    this.height,
    this.radius = 20,
  });

  @override
  Widget build(BuildContext context) {
    final placeholder = Container(
      width: width,
      height: height,
      color: context.isDarkMode ? AppColors.darkGrey : AppColors.grey,
      child: const Icon(Icons.music_note, color: Colors.white54, size: 40),
    );

    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: url.isEmpty
          ? placeholder
          : url.startsWith('http')
              ? Image.network(
                  url,
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                  loadingBuilder: (context, child, progress) =>
                      progress == null ? child : placeholder,
                  errorBuilder: (context, error, stack) => placeholder,
                )
              : Image.asset(
                  url,
                  width: width,
                  height: height,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stack) => placeholder,
                ),
    );
  }
}
