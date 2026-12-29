import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../model/story_model.dart';
import 'my_card.dart';
import 'story_cover.dart';

// Shows stories two in a row (used in Library and Favorites)
class StoryGrid extends StatelessWidget {
  const StoryGrid({super.key, required this.stories});

  final List<StoryModel> stories;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (int i = 0; i < stories.length; i += 2)
          Padding(
            padding: const EdgeInsets.only(bottom: 12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(child: StoryCard(story: stories[i])),
                const SizedBox(width: 12),
                Expanded(
                  child: i + 1 < stories.length
                      ? StoryCard(story: stories[i + 1])
                      : const SizedBox(),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class StoryCard extends StatelessWidget {
  const StoryCard({super.key, required this.story});

  final StoryModel story;

  @override
  Widget build(BuildContext context) {
    return MyCard(
      radius: 20,
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          StoryCover(path: story.cover, height: 84),
          const SizedBox(height: 8),
          Text(
            story.title,
            style: Theme.of(context).textTheme.titleSmall
                ?.copyWith(fontSize: 15),
          ),
          const SizedBox(height: 8),
          Row(
            children: [
              Expanded(
                child: Text(
                  'Ages ${story.ages} · ${story.minutes} min',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: Theme.of(context).textTheme.bodySmall
                      ?.copyWith(fontSize: 11),
                ),
              ),
              if (story.isDownloaded)
                SvgPicture.asset('assets/icons/download_green.svg'),
              if (story.isDownloaded && story.isFavorite)
                const SizedBox(width: 4),
              if (story.isFavorite)
                SvgPicture.asset('assets/icons/heart_filled.svg'),
            ],
          ),
        ],
      ),
    );
  }
}
