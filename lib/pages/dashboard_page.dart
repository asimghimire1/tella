import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_color.dart';
import '../utils/my_snackbar.dart';
import 'bottom_pages/favorites_page.dart';
import 'bottom_pages/home_page.dart';
import 'bottom_pages/library_page.dart';
import 'bottom_pages/profile_page.dart';

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  void changeTab(int index) {
    setState(() {
      selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: IndexedStack(
          index: selectedIndex,
          children: [
            HomePage(onSeeAll: () => changeTab(1)),
            const LibraryPage(),
            const FavoritesPage(),
            const ProfilePage(),
          ],
        ),
      ),
      bottomNavigationBar: bottomNavBar(),
    );
  }

  // ---------------- bottom navigation bar ----------------

  Widget bottomNavBar() {
    return Container(
      decoration: const BoxDecoration(
        color: Colors.white,
        border: Border(top: BorderSide(color: AppColor.border, width: 2)),
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(14, 7, 14, 12),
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
    final isSelected = selectedIndex == index;
    final color = isSelected ? AppColor.primary : AppColor.muted;

    return Semantics(
      button: true,
      selected: isSelected,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () => changeTab(index),
        child: Padding(
          padding: const EdgeInsets.all(8),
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
      ),
    );
  }

  // the big purple "+" in the middle
  Widget createButton() {
    return Semantics(
      button: true,
      label: 'Create a story',
      child: GestureDetector(
        onTap: () => showMessage(context, 'Story creation is coming soon!'),
        child: Container(
          width: 58,
          height: 58,
          padding: const EdgeInsets.all(15),
          decoration: const BoxDecoration(
            color: AppColor.primary,
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(color: AppColor.primaryDark, offset: Offset(0, 5)),
            ],
          ),
          child: SvgPicture.asset('assets/icons/nav_plus.svg'),
        ),
      ),
    );
  }
}
