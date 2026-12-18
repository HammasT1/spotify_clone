import 'package:flutter/material.dart';
import 'package:spotify_app/common/widgets/placeholder/coming_soon.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        automaticallyImplyLeading: false,
        backgroundColor: Colors.transparent,
        title: const Text(
          'Profile',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: const ComingSoon(
        icon: Icons.person_rounded,
        title: 'Your Profile',
        message: 'Your account details and sign out will be here.',
      ),
    );
  }
}
