import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // the screen shown for each tab (empty for now)
    List<Widget> screens = [
      homeScreen(),
      emptyScreen(
        'Library',
        'Your shelf is empty',
        'Stories you create will be kept here, ready for bedtime.',
      ),
      emptyScreen(
        'Favorites',
        'No favorites yet',
        'Tap the heart on a story you love and it will show up here.',
      ),
      emptyScreen(
        'Profile',
        'Profile coming soon',
        'Child profiles, family voices and settings will live here.',
      ),
    ];

    return Scaffold(
      backgroundColor: Color(0xFFFFF7EA),
      body: SafeArea(child: screens[selectedIndex]),
      bottomNavigationBar: bottomNavBar(),
    );
  }

  // ---------------- bottom navigation bar ----------------

  Widget bottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: Color(0xFFF0E4CE), width: 2)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 12),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              navItem(0, 'assets/icons/nav_home.svg', 'Home'),
              navItem(1, 'assets/icons/nav_book.svg', 'Library'),
              createButton(),
              navItem(2, 'assets/icons/nav_heart.svg', 'Favorites'),
              navItem(3, 'assets/icons/nav_user.svg', 'Profile'),
            ],
          ),
        ),
      ),
    );
  }

  Widget navItem(int index, String iconPath, String label) {
    bool isSelected = selectedIndex == index;
    Color color = isSelected ? Color(0xFF7B5CFF) : Color(0xFF9A93B5);

    return GestureDetector(
      onTap: () {
        setState(() {
          selectedIndex = index;
        });
      },
      child: SizedBox(
        width: 56,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SvgPicture.asset(
              iconPath,
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontSize: 11,
                fontWeight: FontWeight.w800,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // the big purple "+" in the middle
  Widget createButton() {
    return GestureDetector(
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Story creation is coming soon!')),
        );
      },
      child: Container(
        width: 58,
        height: 58,
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          color: Color(0xFF7B5CFF),
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(color: Color(0xFF5A3EE0), offset: Offset(0, 5)),
          ],
        ),
        child: SvgPicture.asset('assets/icons/nav_plus.svg'),
      ),
    );
  }

  // ---------------- screens ----------------

  Widget homeScreen() {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 0),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 24,
                backgroundColor: Color(0xFFFFC83D),
                child: Text(
                  'T',
                  style: TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2A1F4E),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              const Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Hello there',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF9A93B5),
                      ),
                    ),
                    Text(
                      'Your stories',
                      style: TextStyle(
                        fontFamily: 'Fredoka',
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2A1F4E),
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                width: 44,
                height: 44,
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  border: Border.all(color: Color(0xFFF0E4CE), width: 2),
                ),
                child: const Icon(
                  Icons.notifications_none_rounded,
                  color: Color(0xFF2A1F4E),
                ),
              ),
            ],
          ),
        ),
        Expanded(
          child: emptyMessage(
            'No stories yet',
            "Tap the + button below to make tonight's very first story.",
          ),
        ),
      ],
    );
  }

  Widget emptyScreen(String title, String heading, String message) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 0),
          child: Text(
            title,
            style: const TextStyle(
              fontFamily: 'Fredoka',
              fontSize: 28,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2A1F4E),
            ),
          ),
        ),
        Expanded(child: emptyMessage(heading, message)),
      ],
    );
  }

  // mascot + text shown in the middle of an empty screen
  Widget emptyMessage(String heading, String message) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(40),
        child: Column(
          children: [
            Container(
              width: 160,
              height: 160,
              decoration: const BoxDecoration(
                color: Color(0xFFFFE9B0),
                shape: BoxShape.circle,
              ),
              child: Image.asset('assets/images/mascot_jumping.png'),
            ),
            const SizedBox(height: 18),
            Text(
              heading,
              style: const TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Color(0xFF2A1F4E),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w600,
                color: Color(0xFF5F5784),
                height: 1.4,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
