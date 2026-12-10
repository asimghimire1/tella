import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import 'home.dart';

// ---------------- LOGIN ----------------

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

  void login() {
    // just for testing: log in straight away, no checks
    // TODO: connect real login (Firebase etc.)
    goToHome(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF7EA),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              backButton(context),
              const SizedBox(height: 12),
              Image.asset('assets/images/logo.png', width: 78, height: 64),
              const SizedBox(height: 12),
              const Text('Welcome back', style: titleStyle),
              const SizedBox(height: 12),
              const Text(
                "Log in to keep tonight's story going.",
                style: subtitleStyle,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Email',
                hint: 'asim@tella.com',
                iconPath: 'assets/icons/mail.svg',
                controller: emailController,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Password',
                hint: 'Your password',
                iconPath: 'assets/icons/lock.svg',
                controller: passwordController,
                isPassword: true,
              ),
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    showMessage(context, 'Password reset is coming soon');
                  },
                  child: const Text('Forgot password?', style: linkStyle),
                ),
              ),
              CustomButton(text: 'Log in', onTap: login),
              const SizedBox(height: 12),
              orDivider(),
              const SizedBox(height: 12),
              googleButton(context),
              Row(
                children: [
                  const Text('New to Tella?', style: smallTextStyle),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const SignUpPage(),
                        ),
                      );
                    },
                    child: const Text('Create an account', style: linkStyle),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- SIGN UP ----------------

class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});

  @override
  State<SignUpPage> createState() => _SignUpPageState();
}

class _SignUpPageState extends State<SignUpPage> {
  TextEditingController nameController = TextEditingController();
  TextEditingController emailController = TextEditingController();
  TextEditingController passwordController = TextEditingController();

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
    // TODO: connect real sign up (Firebase etc.)
    goToHome(context);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFFFF7EA),
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              backButton(context),
              const SizedBox(height: 12),
              Image.asset('assets/images/logo.png', width: 78, height: 64),

              const Text('Create account', style: titleStyle),
              const SizedBox(height: 12),
              const Text(
                'Bedtime magic is one minute away.',
                style: subtitleStyle,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Your name',
                hint: 'e.g. Asim',
                iconPath: 'assets/icons/nav_user.svg',
                controller: nameController,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Email',
                hint: 'asim@tella.com',
                iconPath: 'assets/icons/mail.svg',
                controller: emailController,
              ),
              const SizedBox(height: 12),
              CustomTextField(
                label: 'Password',
                hint: 'At least 6 characters',
                iconPath: 'assets/icons/lock.svg',
                controller: passwordController,
                isPassword: true,
              ),
              const SizedBox(height: 24),
              CustomButton(
                text: 'Create account',
                icon: SvgPicture.asset('assets/icons/spark.svg'),
                onTap: signUp,
              ),
              const SizedBox(height: 12),
              orDivider(),
              const SizedBox(height: 12),
              googleButton(context),
              Row(
                children: [
                  const Text('Already have an account?', style: smallTextStyle),
                  TextButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const LoginPage(),
                        ),
                      );
                    },
                    child: const Text('Log in', style: linkStyle),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// ---------------- shared stuff for both pages ----------------

const titleStyle = TextStyle(
  fontFamily: 'Fredoka',
  fontSize: 34,
  fontWeight: FontWeight.bold,
  color: Color(0xFF2A1F4E),
);

const subtitleStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: Color(0xFF5F5784),
);

const smallTextStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w600,
  color: Color(0xFF5F5784),
);

const linkStyle = TextStyle(
  fontSize: 15,
  fontWeight: FontWeight.w800,
  color: Color(0xFF7B5CFF),
);

void goToHome(BuildContext context) {
  // remove all old pages so "back" doesn't return to login
  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(builder: (context) => const HomePage()),
    (route) => false,
  );
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
}

Widget backButton(BuildContext context) {
  return GestureDetector(
    onTap: () {
      Navigator.pop(context);
    },
    child: Container(
      width: 44,
      height: 44,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: Color(0xFFF0E4CE), width: 2),
      ),
      child: SvgPicture.asset('assets/icons/arrow_left.svg'),
    ),
  );
}

Widget orDivider() {
  return Row(
    children: [
      Expanded(child: Container(height: 2, color: Color(0xFFE6D5B6))),
      const Padding(
        padding: EdgeInsets.symmetric(horizontal: 12),
        child: Text(
          'or',
          style: TextStyle(
            fontWeight: FontWeight.w800,
            color: Color(0xFF9A93B5),
          ),
        ),
      ),
      Expanded(child: Container(height: 2, color: Color(0xFFE6D5B6))),
    ],
  );
}

Widget googleButton(BuildContext context) {
  return CustomButton(
    text: 'Continue with Google',
    isWhite: true,
    icon: const Text(
      'G',
      style: TextStyle(
        fontFamily: 'Fredoka',
        fontSize: 20,
        fontWeight: FontWeight.bold,
        color: Color(0xFFFF6F61),
      ),
    ),
    onTap: () {
      // TODO: real Google sign in
      goToHome(context);
    },
  );
}

// ---------------- button and text field (used on these pages and onboarding) ----------------

// Big rounded button with the "3D" shadow from the design.
// Purple by default, or white when isWhite is true.
class CustomButton extends StatelessWidget {
  final String text;
  final VoidCallback onTap;
  final bool isWhite;
  final Widget? icon;

  const CustomButton({
    super.key,
    required this.text,
    required this.onTap,
    this.isWhite = false,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 16),
        decoration: BoxDecoration(
          color: isWhite ? Colors.white : Color(0xFF7B5CFF),
          borderRadius: BorderRadius.circular(18),
          border: isWhite
              ? Border.all(color: Color(0xFFE6D5B6), width: 2)
              : null,
          boxShadow: [
            BoxShadow(
              color: isWhite ? Color(0xFFE6D5B6) : Color(0xFF5A3EE0),
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            icon ?? const SizedBox(),
            SizedBox(width: icon == null ? 0 : 10),
            Text(
              text,
              style: TextStyle(
                fontFamily: 'Fredoka',
                fontSize: 18,
                fontWeight: FontWeight.w600,
                color: isWhite ? Color(0xFF2A1F4E) : Colors.white,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Text field with a label on top and an icon on the left.
// If isPassword is true it hides the text and shows an eye button.
class CustomTextField extends StatefulWidget {
  final String label;
  final String hint;
  final String iconPath;
  final TextEditingController controller;
  final bool isPassword;

  const CustomTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.iconPath,
    required this.controller,
    this.isPassword = false,
  });

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  bool hidePassword = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          widget.label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
            color: Color(0xFF5F5784),
          ),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          obscureText: widget.isPassword && hidePassword,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: Color(0xFF2A1F4E),
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            hintStyle: const TextStyle(color: Color(0xFF9A93B5)),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.all(16),
            prefixIcon: Padding(
              padding: const EdgeInsets.all(14),
              child: SvgPicture.asset(
                widget.iconPath,
                width: 20,
                height: 20,
                colorFilter: const ColorFilter.mode(
                  Color(0xFF9A93B5),
                  BlendMode.srcIn,
                ),
              ),
            ),
            suffixIcon: widget.isPassword
                ? IconButton(
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                    icon: SvgPicture.asset(
                      'assets/icons/eye.svg',
                      width: 20,
                      height: 20,
                    ),
                  )
                : null,
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFFE6D5B6), width: 2),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(16),
              borderSide: const BorderSide(color: Color(0xFF7B5CFF), width: 2),
            ),
          ),
        ),
      ],
    );
  }
}
