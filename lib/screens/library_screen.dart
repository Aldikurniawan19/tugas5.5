import 'package:flutter/material.dart';
import '../core/app_colors.dart';

class LibraryScreen extends StatefulWidget {
  const LibraryScreen({super.key});

  @override
  State<LibraryScreen> createState() => _LibraryScreenState();
}

class _LibraryScreenState extends State<LibraryScreen> {
  int _selectedFilterIndex = 0;
  final List<String> _filters = [
    'Playlists',
    'Podcasts',
    'Albums',
    'Artists',
    'Downloaded',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _buildAppBar(),
      body: Column(
        children: [
          _buildFilterChips(),
          _buildSortAndActionRow(),
          Expanded(child: _buildLibraryGrid()),
        ],
      ),
    );
  }

  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: AppColors.background,
      elevation: 0,
      title: Row(
        children: [
          const SizedBox(width: 12),
          const Text(
            'Your Library',
            style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
          ),
        ],
      ),
      actions: [
        IconButton(icon: const Icon(Icons.search), onPressed: () {}),
        IconButton(icon: const Icon(Icons.add), onPressed: () {}),
      ],
    );
  }

  Widget _buildFilterChips() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      physics: const BouncingScrollPhysics(),
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        children: List.generate(_filters.length, (index) {
          final isSelected = _selectedFilterIndex == index;
          return Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: GestureDetector(
              onTap: () {
                setState(() {
                  _selectedFilterIndex = isSelected ? -1 : index;
                });
              },
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16.0,
                  vertical: 8.0,
                ),
                decoration: BoxDecoration(
                  color: isSelected
                      ? AppColors.primary
                      : AppColors.surfaceLight,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  _filters[index],
                  style: TextStyle(
                    color: isSelected ? Colors.black : Colors.white,
                    fontSize: 12,
                    fontWeight: isSelected
                        ? FontWeight.bold
                        : FontWeight.normal,
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildSortAndActionRow() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.swap_vert, size: 20),
              SizedBox(width: 8),
              Text(
                'Recents',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14),
              ),
            ],
          ),
          const Icon(Icons.grid_view, size: 20, color: AppColors.primary),
        ],
      ),
    );
  }

  Widget _buildLibraryGrid() {
    final List<Map<String, dynamic>> libraryItems = [
      {
        'title': 'Liked Songs',
        'subtitle': 'Playlist • 128 songs',
        'isPinned': true,
        'type': 'liked',
      },
      {
        'title': 'New Episodes',
        'subtitle': 'Updated today',
        'isPinned': true,
        'type': 'podcasts',
      },
      {
        'title': 'Tugas Kuliah Sistem Informasi',
        'subtitle': 'Playlist • Aldi',
        'isPinned': false,
        'type': 'playlist',
      },
      {
        'title': 'Coding Focus',
        'subtitle': 'Playlist • Spotify',
        'isPinned': false,
        'type': 'playlist',
      },
      {
        'title': 'Mew',
        'subtitle': 'Artist',
        'isPinned': false,
        'type': 'artist',
      },
      {
        'title': 'Arch Linux Podcast',
        'subtitle': 'Podcast • Tech',
        'isPinned': false,
        'type': 'podcasts',
      },
      {
        'title': 'CachyOS Mix',
        'subtitle': 'Playlist • Auto',
        'isPinned': false,
        'type': 'playlist',
      },
      {
        'title': 'Hyprland Chill',
        'subtitle': 'Playlist • User',
        'isPinned': false,
        'type': 'playlist',
      },
    ];

    return GridView.builder(
      padding: const EdgeInsets.only(
        left: 16.0,
        right: 16.0,
        bottom: 100.0,
        top: 8.0,
      ),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2, 
        crossAxisSpacing: 16,
        mainAxisSpacing: 24,
        childAspectRatio:
            0.75, 
      ),
      itemCount: libraryItems.length,
      itemBuilder: (context, index) {
        final item = libraryItems[index];
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: SizedBox(
                width: double.infinity, 
                child: _buildGridIcon(item['type']!),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              item['title']!,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
              maxLines:
                  1,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 4),
            Row(
              children: [
                if (item['isPinned'] == true) ...[
                  const Icon(
                    Icons.push_pin,
                    color: AppColors.primary,
                    size: 12,
                  ),
                  const SizedBox(width: 4),
                ],
                Expanded(
                  child: Text(
                    item['subtitle']!,
                    style: const TextStyle(
                      color: AppColors.textSecondary,
                      fontSize: 12,
                    ),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ],
        );
      },
    );
  }

  Widget _buildGridIcon(String type) {
    if (type == 'liked') {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          gradient: const LinearGradient(
            colors: [Colors.deepPurple, Colors.white],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
        ),
        child: const Icon(Icons.favorite, color: Colors.white, size: 48),
      );
    } else if (type == 'artist') {
      return Container(
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: Colors.blueGrey,
        ),
        child: const Icon(Icons.person, color: Colors.white, size: 64),
      );
    } else {
      return Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8),
          color: Colors.grey[800],
        ),
        child: const Icon(Icons.music_note, color: Colors.white54, size: 48),
      );
    }
  }
}
