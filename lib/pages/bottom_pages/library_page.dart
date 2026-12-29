import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../model/story_model.dart';
import '../../theme/app_color.dart';
import '../../utils/my_snackbar.dart';
import '../../widgets/section_title.dart';
import '../../widgets/story_grid.dart';

class LibraryPage extends StatefulWidget {
  const LibraryPage({super.key});

  @override
  State<LibraryPage> createState() => _LibraryPageState();
}

class _LibraryPageState extends State<LibraryPage> {
  final filters = ['All', 'Favorites', 'Bedtime', 'Adventure'];
  String selectedFilter = 'All';
  String searchText = '';

  // dummy stories that match the selected chip and the search text
  List<StoryModel> get visibleStories {
    final search = searchText.trim().toLowerCase();

    return dummyStories.where((story) {
      final matchesFilter =
          selectedFilter == 'All' ||
          (selectedFilter == 'Favorites' && story.isFavorite) ||
          selectedFilter == story.category;
      final matchesSearch = '${story.title} ${story.category} ${story.lesson}'
          .toLowerCase()
          .contains(search);
      return matchesFilter && matchesSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final stories = visibleStories;

    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text('Library', style: textTheme.headlineMedium),
                    ),
                    downloadButton(),
                  ],
                ),
                const SizedBox(height: 14),
                searchField(),
              ],
            ),
          ),
          const SizedBox(height: 14),

          // goes to the edge of the screen, so it needs its own padding
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [for (final filter in filters) filterChip(filter)],
            ),
          ),
          const SizedBox(height: 14),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Column(
              children: [
                Row(
                  children: [
                    playlistCard(
                      title: 'Bedtime Calm',
                      subtitle: 'Playlist · 6 stories',
                      iconPath: 'assets/icons/moon_yellow.svg',
                      color: AppColor.night,
                      iconBackground: AppColor.nightLight,
                      subtitleColor: AppColor.nightText,
                    ),
                    const SizedBox(width: 12),
                    playlistCard(
                      title: 'Brave Adventures',
                      subtitle: 'Playlist · 4 stories',
                      iconPath: 'assets/icons/spark_small.svg',
                      color: AppColor.coral,
                      iconBackground: AppColor.coralDark,
                      subtitleColor: AppColor.coralLight,
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                SectionTitle(
                  title: selectedFilter == 'All'
                      ? 'All stories'
                      : selectedFilter,
                  trailing: stories.length == 1
                      ? '1 story'
                      : '${stories.length} stories',
                ),
                const SizedBox(height: 14),
                if (stories.isEmpty)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 24),
                    child: Text(
                      'No stories found. Try another search.',
                      style: textTheme.bodyMedium,
                    ),
                  )
                else
                  StoryGrid(stories: stories),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget downloadButton() {
    return GestureDetector(
      onTap: () => showMessage(context, 'Downloads are coming soon!'),
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColor.border, width: 2),
        ),
        child: SvgPicture.asset(
          'assets/icons/download.svg',
          semanticsLabel: 'Downloads',
        ),
      ),
    );
  }

  Widget searchField() {
    return TextField(
      onChanged: (value) {
        setState(() {
          searchText = value;
        });
      },
      style: const TextStyle(
        fontSize: 15,
        fontWeight: FontWeight.w700,
        color: AppColor.ink,
      ),
      decoration: InputDecoration(
        hintText: 'Search stories, themes or lessons',
        contentPadding: const EdgeInsets.all(14),
        prefixIcon: Padding(
          padding: const EdgeInsets.only(left: 18, right: 10),
          child: SvgPicture.asset(
            'assets/icons/search.svg',
            width: 20,
            height: 20,
          ),
        ),
        prefixIconConstraints: const BoxConstraints(minHeight: 48),
      ),
    );
  }

  Widget filterChip(String filter) {
    final isSelected = selectedFilter == filter;
    final color = isSelected ? Colors.white : AppColor.ink;

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedFilter = filter;
        });
      },
      child: Container(
        margin: const EdgeInsets.only(right: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected ? AppColor.ink : null,
          borderRadius: BorderRadius.circular(30),
          border: Border.all(
            color: isSelected ? AppColor.ink : AppColor.borderDark,
            width: 2,
          ),
        ),
        child: Row(
          children: [
            if (filter == 'Favorites') ...[
              SvgPicture.asset(
                'assets/icons/heart_outline.svg',
                colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
              ),
              const SizedBox(width: 6),
            ],
            Text(
              filter,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget playlistCard({
    required String title,
    required String subtitle,
    required String iconPath,
    required Color color,
    required Color iconBackground,
    required Color subtitleColor,
  }) {
    final textTheme = Theme.of(context).textTheme;

    return Expanded(
      child: GestureDetector(
        onTap: () => showMessage(context, 'Playlists are coming soon!'),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(
                radius: 18,
                backgroundColor: iconBackground,
                child: SvgPicture.asset(iconPath),
              ),
              const SizedBox(height: 6),
              Text(
                title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: textTheme.titleSmall?.copyWith(color: Colors.white),
              ),
              const SizedBox(height: 6),
              Text(
                subtitle,
                style: textTheme.bodySmall?.copyWith(
                  fontSize: 12,
                  color: subtitleColor,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
