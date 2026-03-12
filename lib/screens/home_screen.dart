import 'package:flutter/material.dart';
import '../widgets/section_title.dart';
import '../widgets/grid_sections.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: const Text(
          'Good morning',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_none),
            onPressed: () {},
          ),
          IconButton(icon: const Icon(Icons.history), onPressed: () {}),
          IconButton(
            icon: const Icon(Icons.settings_outlined),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        physics: const BouncingScrollPhysics(),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              SectionTitle(title: 'Recently Played (Grid.count)'),
              RecentlyPlayedGrid(),

              SectionTitle(title: 'Made For You (Grid.extent)'),
              MadeForYouGrid(),

              SectionTitle(title: 'Your Top Mixes (Grid.builder)'),
              TopMixesGrid(),

              SectionTitle(title: 'Suggested Artists (Grid.custom)'),
              SuggestedArtistsGrid(),

              SizedBox(height: 32), 
            ],
          ),
        ),
      ),
    );
  }
}
