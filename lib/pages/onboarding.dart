import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_color.dart';
import '../widgets/my_button.dart';
import 'authentication.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  PageController pageController = PageController();
  int currentPage = 0;

  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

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
                    circleColor: AppColor.yellow,
                    title: 'Tell a story.\nHear it ',
                    highlight: 'come alive.',
                    description: 'Bedtime stories made for your kid, read out loud, drawn and even turned into a 1 minute cartoon.',
                    chip1: buildChip(
                      'Read',
                      SvgPicture.asset('assets/icons/chip_book.svg'),
                      AppColor.blue,
                      AppColor.blueDark,
                    ),
                    chip2: buildChip(
                      'Listen',
                      SvgPicture.asset('assets/icons/chip_headphones.svg'),
                      AppColor.coral,
                      AppColor.coralDark,
                    ),
                    chip3: buildChip(
                      'Watch',
                      SvgPicture.asset('assets/icons/chip_tv.svg'),
                      AppColor.green,
                      AppColor.greenDark,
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
                      chipIcon(Icons.photo_camera_rounded),
                      AppColor.coral,
                      AppColor.coralDark,
                    ),
                    chip2: buildChip(
                      'Draw',
                      chipIcon(Icons.brush_rounded),
                      AppColor.primary,
                      AppColor.primaryDark,
                    ),
                    chip3: buildChip(
                      'Magic',
                      chipIcon(Icons.auto_awesome),
                      AppColor.green,
                      AppColor.greenDark,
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
                      chipIcon(Icons.mic_rounded),
                      AppColor.blue,
                      AppColor.blueDark,
                    ),
                    chip2: buildChip(
                      'Grandpa',
                      chipIcon(Icons.mic_rounded),
                      AppColor.coral,
                      AppColor.coralDark,
                    ),
                    chip3: buildChip(
                      'Dad',
                      chipIcon(Icons.mic_rounded),
                      AppColor.green,
                      AppColor.greenDark,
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
                  MyButton(
                    text: currentPage == 2 ? 'Get started' : 'Next',
                    icon: SvgPicture.asset('assets/icons/spark.svg'),
                    onPressed: nextPage,
                  ),
                  const SizedBox(height: 4),
                  TextButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text('I already have an account'),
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
        color: currentPage == index ? AppColor.primary : AppColor.borderDark,
        borderRadius: BorderRadius.circular(4),
      ),
    );
  }
}

// colored pill like "Read", "Listen", "Watch"
Widget chipIcon(IconData icon) => Icon(icon, color: Colors.white, size: 16);

Widget buildChip(String text, Widget icon, Color color, Color shadowColor) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
    decoration: BoxDecoration(
      color: color,
      borderRadius: BorderRadius.circular(30),
      boxShadow: [BoxShadow(color: shadowColor, offset: const Offset(0, 4))],
    ),
    child: Row(
      children: [
        icon,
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
                  // the first chip sits behind the mascot
                  Positioned(left: 24, top: 70, child: chip1),
                  Positioned(
                    left: 60,
                    top: 32,
                    child: Transform.flip(
                      flipX: flipImage,
                      child: Image.asset(image, width: 270, height: 276),
                    ),
                  ),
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
            style: Theme.of(context).textTheme.headlineLarge
                ?.copyWith(height: 1.08),
            children: [
              TextSpan(text: title),
              TextSpan(
                text: highlight,
                style: const TextStyle(color: AppColor.primary),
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
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(height: 1.4),
          ),
        ),
      ],
    );
  }
}
