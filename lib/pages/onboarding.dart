import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'authentication.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController pageController = PageController();
  int currentPage = 0;

  void nextPage() {
    if (currentPage < 2) {
      pageController.nextPage(
        duration: const Duration(milliseconds: 400),
        curve: Curves.easeInOut,
      );
    } else {
      // last page -> go to sign up
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => const SignUpPage()),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF7EA),
      body: SafeArea(
        child: Column(
          children: [
            // the 3 onboarding pages
            Expanded(
              child: PageView(
                controller: pageController,
                onPageChanged: (index) {
                  setState(() {
                    currentPage = index;
                  });
                },
                children: [
                  OnboardingSlide(
                    image: 'assets/images/mascot_pointing.png',
                    circleColor: Color(0xFFFFC83D),
                    title: 'Tell a story.\nHear it ',
                    highlight: 'come alive.',
                    description: 'Bedtime stories made for your kid, read out loud, drawn and even turned into a 1 minute cartoon.',
                    chip1: buildChip(
                      'Read',
                      Icons.menu_book_rounded,
                      Color(0xFF3AB4FF),
                      Color(0xFF1B8DD6),
                    ),
                    chip2: buildChip(
                      'Listen',
                      Icons.headphones_rounded,
                      Color(0xFFFF6F61),
                      Color(0xFFDC4E41),
                    ),
                    chip3: buildChip(
                      'Watch',
                      Icons.live_tv_rounded,
                      Color(0xFF21C98A),
                      Color(0xFF13A06B),
                    ),
                  ),
                  OnboardingSlide(
                    image: 'assets/images/mascot_jumping.png',
                    circleColor: const Color(0xFF9FDCFF),
                    title: 'Snap a photo.\nGet a ',
                    highlight: 'story back.',
                    description: 'Turn a drawing, a favourite toy or a trip to the park into a brand new bedtime adventure.',
                    chip1: buildChip(
                      'Photo',
                      Icons.photo_camera_rounded,
                      Color(0xFFFF6F61),
                      Color(0xFFDC4E41),
                    ),
                    chip2: buildChip(
                      'Draw',
                      Icons.brush_rounded,
                      Color(0xFF7B5CFF),
                      Color(0xFF5A3EE0),
                    ),
                    chip3: buildChip(
                      'Magic',
                      Icons.auto_awesome,
                      Color(0xFF21C98A),
                      Color(0xFF13A06B),
                    ),
                  ),
                  OnboardingSlide(
                    image: 'assets/images/mascot_pointing.png',
                    flipImage: true,
                    circleColor: const Color(0xFFC9BCFF),
                    title: 'Your voice,\nevery ',
                    highlight: 'single night.',
                    description: 'Record your voice once and Tella reads every story just like you would, even when you are away.',
                    chip1: buildChip(
                      'Mom',
                      Icons.mic_rounded,
                      Color(0xFF3AB4FF),
                      Color(0xFF1B8DD6),
                    ),
                    chip2: buildChip(
                      'Grandpa',
                      Icons.mic_rounded,
                      Color(0xFFFF6F61),
                      Color(0xFFDC4E41),
                    ),
                    chip3: buildChip(
                      'Dad',
                      Icons.mic_rounded,
                      Color(0xFF21C98A),
                      Color(0xFF13A06B),
                    ),
                  ),
                ],
              ),
            ),

            // dots, button and login link
            Padding(
              padding: const EdgeInsets.fromLTRB(28, 14, 28, 16),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [buildDot(0), buildDot(1), buildDot(2)],
                  ),
                  const SizedBox(height: 20),
                  CustomButton(
                    text: currentPage == 2 ? 'Get started' : 'Next',
                    icon: SvgPicture.asset('assets/icons/spark.svg'),
                    onTap: nextPage,
                  ),
                  const SizedBox(height: 14),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text(
                      'I already have an account',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.w800,
                        color: Color(0xFF7B5CFF),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  // small dot under the pages (the active one is wider)
  Widget buildDot(int index) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 250),
      margin: const EdgeInsets.symmetric(horizontal: 3),
      width: currentPage == index ? 22 : 8,
      height: 8,
      decoration: BoxDecoration(
        color: currentPage == index ? Color(0xFF7B5CFF) : Color(0xFFE6D5B6),
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// colored pill like "Read", "Listen", "Watch"
Widget buildChip(String text, IconData icon, Color color, Color shadowColor) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(30),
      boxShadow: [BoxShadow(color: shadowColor, offset: const Offset(0, 4))],
    ),
    child: Row(
      children: [
        Icon(icon, color: Colors.white, size: 16),
        const SizedBox(width: 6),
        Text(
          text,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: Colors.white,
          ),
        ),
      ],
    ),
  );
}

// one onboarding page: picture at the top, then logo, title and text
class OnboardingSlide extends StatelessWidget {
  final String image;
  final bool flipImage;
  final Color circleColor;
  final String title;
  final String highlight;
  final String description;
  final Widget chip1;
  final Widget chip2;
  final Widget chip3;

  const OnboardingSlide({
    super.key,
    required this.image,
    required this.circleColor,
    required this.title,
    required this.highlight,
    required this.description,
    required this.chip1,
    required this.chip2,
    required this.chip3,
    this.flipImage = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const SizedBox(height: 20),

        // FittedBox makes the picture smaller on small phones
        Expanded(
          child: FittedBox(
            child: SizedBox(
              width: 390,
              height: 346,
              child: Stack(
                children: [
                  Positioned(
                    left: 30,
                    top: 8,
                    child: Image.asset(
                      'assets/images/ring_dashed.png',
                      width: 330,
                      height: 330,
                    ),
                  ),
                  Positioned(
                    left: 50,
                    top: 28,
                    child: Container(
                      width: 290,
                      height: 290,
                      decoration: BoxDecoration(
                        color: circleColor,
                        shape: BoxShape.circle,
                      ),
                    ),
                  ),
                  Positioned(
                    left: 60,
                    top: 32,
                    child: Transform.flip(
                      flipX: flipImage,
                      child: Image.asset(image, width: 270, height: 276),
                    ),
                  ),
                  Positioned(left: 24, top: 70, child: chip1),
                  Positioned(left: 285, top: 109, child: chip2),
                  Positioned(left: 34, top: 266, child: chip3),
                ],
              ),
            ),
          ),
        ),

        const SizedBox(height: 18),
        Image.asset('assets/images/logo.png', width: 92, height: 76),
        const SizedBox(height: 14),
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: const TextStyle(
              fontFamily: 'Fredoka',
              fontSize: 34,
              fontWeight: FontWeight.bold,
              color: Color(0xFF2A1F4E),
              height: 1.1,
            ),
            children: [
              TextSpan(text: title),
              TextSpan(
                text: highlight,
                style: const TextStyle(color: Color(0xFF7B5CFF)),
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 28),
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF5F5784),
              height: 1.4,
            ),
          ),
        ),
      ],
    );
  }
}
