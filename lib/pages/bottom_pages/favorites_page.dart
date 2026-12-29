import 'package:material_ui/material_ui.dart';

import '../../model/story_model.dart';
import '../../widgets/section_title.dart';
import '../../widgets/story_grid.dart';

class FavoritesPage extends StatelessWidget {
  const FavoritesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final stories = dummyStories.where((story) => story.isFavorite).toList();

    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Favorites', style: textTheme.headlineMedium),
          const SizedBox(height: 4),
          Text(
            'The stories Aarav asks for again and again.',
            style: textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          SectionTitle(
            title: 'Loved stories',
            trailing: '${stories.length} stories',
          ),
          const SizedBox(height: 14),
          StoryGrid(stories: stories),
        ],
      ),
    );
  }
}
