import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../model/story_model.dart';
import '../../theme/app_color.dart';
import '../../utils/my_snackbar.dart';
import '../../widgets/my_button.dart';
import '../../widgets/my_card.dart';
import '../../widgets/section_title.dart';
import '../../widgets/story_cover.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key, required this.onSeeAll});

  // opens the Library tab
  final VoidCallback onSeeAll;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        children: [
          header(context),
          const SizedBox(height: 14),
          tonightCard(context, dummyStories[0]),
          const SizedBox(height: 14),
          const SectionTitle(title: 'Make something new'),
          const SizedBox(height: 14),
          Row(
            children: [
              actionTile(
                context,
                title: 'Create a story',
                iconPath: 'assets/icons/wand.svg',
                color: AppColor.primary,
                background: AppColor.primaryLight,
              ),
              const SizedBox(width: 12),
              actionTile(
                context,
                title: 'Photo to story',
                iconPath: 'assets/icons/camera.svg',
                color: AppColor.coral,
                background: AppColor.coralLight,
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              actionTile(
                context,
                title: "Kid's Studio",
                iconPath: 'assets/icons/branch.svg',
                color: AppColor.blue,
                background: AppColor.blueLight,
              ),
              const SizedBox(width: 12),
              actionTile(
                context,
                title: 'Family voices',
                iconPath: 'assets/icons/mic.svg',
                color: AppColor.green,
                background: AppColor.greenLight,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SectionTitle(
            title: 'Keep listening',
            trailing: 'See all',
            onTrailingTap: onSeeAll,
          ),
          const SizedBox(height: 14),
          keepListeningCard(context, dummyStories[4]),
        ],
      ),
    );
  }

  // avatar, greeting and notification bell
  Widget header(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Row(
      children: [
        CircleAvatar(
          radius: 24,
          backgroundColor: AppColor.yellow,
          child: Text('A', style: textTheme.titleLarge),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Good evening', style: textTheme.bodySmall),
              Text("Aarav's stories", style: textTheme.titleLarge),
            ],
          ),
        ),
        GestureDetector(
          onTap: () => showMessage(context, 'No new notifications'),
          child: SvgPicture.asset(
            'assets/icons/bell_button.svg',
            semanticsLabel: 'Notifications',
          ),
        ),
      ],
    );
  }

  // the dark "Tonight's Story Drop" card
  Widget tonightCard(BuildContext context, StoryModel story) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 11),
      decoration: BoxDecoration(
        color: AppColor.night,
        borderRadius: BorderRadius.circular(28),
      ),
      child: Column(
        children: [
          Row(
            children: [
              StoryCover(
                path: story.cover,
                width: 104,
                height: 104,
                radius: 20,
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppColor.yellow,
                        borderRadius: BorderRadius.circular(30),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          SvgPicture.asset('assets/icons/moon.svg'),
                          const SizedBox(width: 6),
                          const Flexible(
                            child: Text(
                              "Tonight's Story Drop",
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 12,
                                fontWeight: FontWeight.w800,
                                color: AppColor.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      story.title,
                      style: textTheme.titleMedium?.copyWith(
                        color: Colors.white,
                        height: 1.1,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      '${story.lesson} · ${story.minutes} min · New',
                      style: textTheme.bodySmall?.copyWith(
                        color: AppColor.nightText,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          MyButton(
            text: "Play tonight's story",
            type: MyButtonType.yellow,
            isSmall: true,
            icon: SvgPicture.asset('assets/icons/play.svg'),
            onPressed: () => showMessage(context, 'The player is coming soon!'),
          ),
        ],
      ),
    );
  }

  // one colored box of "Make something new"
  Widget actionTile(
    BuildContext context, {
    required String title,
    required String iconPath,
    required Color color,
    required Color background,
  }) {
    return Expanded(
      child: GestureDetector(
        onTap: () => showMessage(context, '$title is coming soon!'),
        child: Container(
          padding: const EdgeInsets.all(14),
          decoration: BoxDecoration(
            color: background,
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 40,
                height: 40,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: SvgPicture.asset(iconPath),
              ),
              const SizedBox(height: 10),
              Text(title, style: Theme.of(context).textTheme.titleSmall),
            ],
          ),
        ),
      ),
    );
  }

  Widget keepListeningCard(BuildContext context, StoryModel story) {
    final textTheme = Theme.of(context).textTheme;

    return MyCard(
      padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
      child: Row(
        children: [
          StoryCover(path: story.cover, width: 56, height: 56),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  story.title,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: textTheme.titleSmall?.copyWith(fontSize: 15),
                ),
                const SizedBox(height: 6),
                LinearProgressIndicator(
                  value: 0.65,
                  minHeight: 7,
                  color: AppColor.green,
                  backgroundColor: AppColor.border,
                  borderRadius: BorderRadius.circular(4),
                ),
                const SizedBox(height: 6),
                Text(
                  '3 min left',
                  style: textTheme.bodySmall?.copyWith(fontSize: 12),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: () => showMessage(context, 'The player is coming soon!'),
            child: CircleAvatar(
              radius: 20,
              backgroundColor: AppColor.primary,
              child: SvgPicture.asset(
                'assets/icons/play_small.svg',
                semanticsLabel: 'Play',
              ),
            ),
          ),
        ],
      ),
    );
  }
}
