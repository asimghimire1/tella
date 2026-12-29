import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_color.dart';
 import '../utils/my_snackbar.dart';
import '../widgets/my_button.dart';
import '../widgets/my_textfield.dart';
import 'dashboard_page.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void login() {
    // just for testing: sidhai login huncha aile

    goToDashboard(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Welcome back',
      subtitle: "Log in to keep tonight's story going.",
      showMascot: true,
      children: [
        MyTextField(
          label: 'Email',
          hint: 'asim@tella.app',
          iconPath: 'assets/icons/mail.svg',
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        MyTextField(
          label: 'Password',
          hint: 'Your password',
          iconPath: 'assets/icons/lock.svg',
          controller: passwordController,
          isPassword: true,
        ),
        const SizedBox(height: 4),
        Align(
          alignment: Alignment.centerRight,
          child: LinkText(
            text: 'Forgot password?',
            onTap: () => showMessage(context, 'Password reset is coming soon'),
          ),
        ),
        const SizedBox(height: 4),
        MyButton(text: 'Log in', onPressed: login),
        const SizedBox(height: 9),
        const OrDivider(),
        const SizedBox(height: 14),
        const GoogleButton(),
        SwitchPageText(
          question: 'New to Tella?',
          link: 'Create an account',
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const SignUpPage()),
            );
          },
        ),
      ],
    );
  }
}

//  SIGN UP

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  void signUp() {
    if (nameController.text.isEmpty ||
        emailController.text.isEmpty ||
        passwordController.text.isEmpty) {
      showMessage(context, 'Please fill in all the fields');
      return;
    }
    if (passwordController.text.length < 6) {
      showMessage(context, 'Password must be at least 6 characters');
      return;
    }

    goToDashboard(context);
  }

  @override
  Widget build(BuildContext context) {
    return AuthLayout(
      title: 'Create account',
      subtitle: 'Bedtime magic is one minute away.',
      children: [
        MyTextField(
          label: 'Your name',
          hint: 'e.g. Asim',
          iconPath: 'assets/icons/nav_user.svg',
          controller: nameController,
        ),
        const SizedBox(height: 14),
        MyTextField(
          label: 'Email',
          hint: 'asim@tella.app',
          iconPath: 'assets/icons/mail.svg',
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
        ),
        const SizedBox(height: 14),
        MyTextField(
          label: 'Password',
          hint: 'At least 6 characters',
          iconPath: 'assets/icons/lock.svg',
          controller: passwordController,
          isPassword: true,
        ),
        const SizedBox(height: 22),
        MyButton(
          text: 'Create account',
          icon: SvgPicture.asset('assets/icons/spark.svg'),
          onPressed: signUp,
        ),
        const SizedBox(height: 9),
        const OrDivider(),
        const SizedBox(height: 14),
        const GoogleButton(),
        SwitchPageText(
          question: 'Already have an account?',
          link: 'Log in',
          onTap: () {
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginPage()),
            );
          },
        ),
      ],
    );
  }
}

// ---------------- shared stuff for both pages ----------------

void goToDashboard(BuildContext context) {
  // remove all old pages so "back" doesn't return to login
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => const DashboardPage()),
    (route) => false,
  );
}

// back button, logo, title and subtitle, then the fields of the page.
// It scrolls, so the keyboard never covers the fields.
class AuthLayout extends StatelessWidget {
  const AuthLayout({
    super.key,
    required this.title,
    required this.subtitle,
    required this.children,
    this.showMascot = false,
  });

  final String title;
  final String subtitle;
  final List<Widget> children;
  final bool showMascot;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    // only show the mascot when there is free space for it
    final hasSpace =
        MediaQuery.sizeOf(context).height > 780 &&
        MediaQuery.viewInsetsOf(context).bottom == 0;

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          if (showMascot && hasSpace)
            Positioned(
              right: -12,
              bottom: -6,
              child: Image.asset(
                'assets/images/mascot_jumping.png',
                width: 140,
                height: 146,
              ),
            ),
          SafeArea(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(24, 8, 24, 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const RoundBackButton(),
                  const SizedBox(height: 14),
                  Image.asset('assets/images/logo.png', width: 104, height: 86),
                  const SizedBox(height: 14),
                  Text(title, style: textTheme.headlineLarge),
                  const SizedBox(height: 10),
                  Text(subtitle, style: textTheme.bodyLarge),
                  const SizedBox(height: 14),
                  ...children,
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class RoundBackButton extends StatelessWidget {
  const RoundBackButton({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Navigator.pop(context),
      child: Container(
        width: 44,
        height: 44,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(color: AppColor.border, width: 2),
        ),
        child: SvgPicture.asset('assets/icons/arrow_left.svg'),
      ),
    );
  }
}

// purple text that can be tapped
class LinkText extends StatelessWidget {
  const LinkText({super.key, required this.text, required this.onTap});

  final String text;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      style: TextButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: 10),
        minimumSize: Size.zero,
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
      ),
      onPressed: onTap,
      child: Text(text),
    );
  }
}

class SwitchPageText extends StatelessWidget {
  const SwitchPageText({
    super.key,
    required this.question,
    required this.link,
    required this.onTap,
  });

  final String question;
  final String link;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      crossAxisAlignment: WrapCrossAlignment.center,
      spacing: 4,
      children: [
        Text(question, style: Theme.of(context).textTheme.bodyMedium),
        LinkText(text: link, onTap: onTap),
      ],
    );
  }
}

class OrDivider extends StatelessWidget {
  const OrDivider({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Container(height: 2, color: AppColor.borderDark)),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Text(
            'or',
            style: Theme.of(context).textTheme.labelLarge
                ?.copyWith(color: AppColor.muted),
          ),
        ),
        Expanded(child: Container(height: 2, color: AppColor.borderDark)),
      ],
    );
  }
}

class GoogleButton extends StatelessWidget {
  const GoogleButton({super.key});

  @override
  Widget build(BuildContext context) {
    return MyButton(
      text: 'Continue with Google',
      type: MyButtonType.white,
      icon: const Text(
        'G',
        style: TextStyle(
          fontFamily: 'Fredoka',
          fontSize: 20,
          fontWeight: FontWeight.w700,
          color: AppColor.coral,
        ),
      ),
      onPressed: () {
        // TODO: real Google sign in
        goToDashboard(context);
      },
    );
  }
}
