import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../../theme/app_color.dart';
import '../../utils/my_snackbar.dart';
import '../../widgets/my_card.dart';
import '../onboarding.dart';

class ProfilePage extends StatefulWidget {
  const ProfilePage({super.key});

  @override
  State<ProfilePage> createState() => _ProfilePageState();
}

class _ProfilePageState extends State<ProfilePage> {
  bool bedtimeReminder = true;
  bool dailyStoryDrops = true;

  void logOut() {
    // remove all old pages so "back" doesn't return to the dashboard
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => const OnboardingPage()),
      (route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 8),
      child: Column(
        children: [
          header(),
          const SizedBox(height: 14),
          parentCard(),
          const SizedBox(height: 9),
          MyCard(
            radius: 24,
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
            child: Column(
              children: [
                settingRow(
                  title: 'Bedtime reminder',
                  subtitle: 'Every night at 7:30 PM',
                  iconPath: 'assets/icons/bell.svg',
                  color: AppColor.yellow,
                  isOn: bedtimeReminder,
                  onTap: () {
                    setState(() {
                      bedtimeReminder = !bedtimeReminder;
                    });
                  },
                ),
                settingRow(
                  title: 'Daily Story Drops',
                  subtitle: 'A new story each evening',
                  iconPath: 'assets/icons/calendar.svg',
                  color: AppColor.primary,
                  isOn: dailyStoryDrops,
                  onTap: () {
                    setState(() {
                      dailyStoryDrops = !dailyStoryDrops;
                    });
                  },
                ),
                settingRow(
                  title: 'Screen time limit',
                  subtitle: '45 minutes a day',
                  iconPath: 'assets/icons/clock.svg',
                  color: AppColor.blue,
                ),
                settingRow(
                  title: 'Offline downloads',
                  subtitle: '6 stories saved',
                  iconPath: 'assets/icons/download_white.svg',
                  color: AppColor.green,
                ),
                settingRow(
                  title: 'Story language',
                  subtitle: 'English, Nepali',
                  iconPath: 'assets/icons/globe.svg',
                  color: AppColor.coral,
                ),
                settingRow(
                  title: 'Privacy and data',
                  subtitle: 'COPPA and GDPR-K',
                  iconPath: 'assets/icons/shield.svg',
                  color: AppColor.ink,
                  isLast: true,
                ),
              ],
            ),
          ),
          TextButton.icon(
            onPressed: logOut,
            style: TextButton.styleFrom(foregroundColor: AppColor.coral),
            icon: SvgPicture.asset('assets/icons/logout.svg'),
            label: const Text('Log out'),
          ),
        ],
      ),
    );
  }

  Widget header() {
    return Row(
      children: [
        Expanded(
          child: Text(
            'Parent area',
            style: Theme.of(context).textTheme.headlineMedium
                ?.copyWith(fontSize: 28),
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
          decoration: BoxDecoration(
            color: AppColor.primaryLight,
            borderRadius: BorderRadius.circular(30),
          ),
          child: Row(
            children: [
              SvgPicture.asset('assets/icons/lock_pin.svg'),
              const SizedBox(width: 6),
              const Text(
                'PIN on',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w800,
                  color: AppColor.primaryDark,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget parentCard() {
    final textTheme = Theme.of(context).textTheme;

    return MyCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 26,
            backgroundColor: AppColor.yellow,
            child: Text('A', style: textTheme.titleLarge),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Asim Ghimire',
                  style: textTheme.titleLarge?.copyWith(fontSize: 18),
                ),
                Text('asim@tella.app', style: textTheme.bodySmall),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
            decoration: BoxDecoration(
              color: AppColor.yellow,
              borderRadius: BorderRadius.circular(30),
            ),
            child: const Text(
              'Family Plus',
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w800,
                color: AppColor.ink,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // one line of the settings card.
  // Shows a switch when isOn is given, otherwise an arrow.
  Widget settingRow({
    required String title,
    required String subtitle,
    required String iconPath,
    required Color color,
    bool? isOn,
    VoidCallback? onTap,
    bool isLast = false,
  }) {
    return Semantics(
      button: isOn == null,
      toggled: isOn,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap ?? () => showMessage(context, '$title is coming soon!'),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 11),
          decoration: BoxDecoration(
            border: isLast
                ? null
                : const Border(
                    bottom: BorderSide(color: AppColor.border, width: 1.5),
                  ),
          ),
          child: Row(
            children: [
              Container(
                width: 38,
                height: 38,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: SvgPicture.asset(iconPath),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: AppColor.ink,
                      ),
                    ),
                    Text(
                      subtitle,
                      style: const TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColor.muted,
                      ),
                    ),
                  ],
                ),
              ),
              if (isOn != null)
                switchButton(isOn)
              else
                SvgPicture.asset('assets/icons/arrow_right.svg'),
            ],
          ),
        ),
      ),
    );
  }

  Widget switchButton(bool isOn) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 200),
      width: 48,
      height: 28,
      padding: const EdgeInsets.all(3),
      alignment: isOn ? Alignment.centerRight : Alignment.centerLeft,
      decoration: BoxDecoration(
        color: isOn ? AppColor.primary : AppColor.borderDark,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const CircleAvatar(radius: 11, backgroundColor: Colors.white),
    );
  }
}
