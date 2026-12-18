import 'package:flutter/material.dart';
import 'package:spotify_app/common/widgets/placeholder/coming_soon.dart';

class LibraryPage extends StatelessWidget {
  const LibraryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Your Library',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: const ComingSoon(
        icon: Icons.favorite_rounded,
        title: 'Liked Songs',
        message: 'Songs you like will show up here.',
      ),
    );
  }
}
