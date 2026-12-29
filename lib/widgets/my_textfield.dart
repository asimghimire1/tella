import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

import '../theme/app_color.dart';

// Text field with a label on top and an icon on the left.
// If isPassword is true it hides the text and shows an eye button.
class MyTextField extends StatefulWidget {
  const MyTextField({
    super.key,
    required this.label,
    required this.hint,
    required this.iconPath,
    required this.controller,
    this.isPassword = false,
    this.keyboardType,
  });

  final String label;
  final String hint;
  final String iconPath;
  final TextEditingController controller;
  final bool isPassword;
  final TextInputType? keyboardType;

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  final focusNode = FocusNode();
  bool hidePassword = true;

  @override
  void initState() {
    super.initState();
    // rebuild so the icon turns purple while the field is selected
    focusNode.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.label, style: Theme.of(context).textTheme.labelLarge),
        const SizedBox(height: 8),
        TextField(
          controller: widget.controller,
          focusNode: focusNode,
          keyboardType: widget.keyboardType,
          obscureText: widget.isPassword && hidePassword,
          style: const TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w700,
            color: AppColor.ink,
          ),
          decoration: InputDecoration(
            hintText: widget.hint,
            prefixIcon: Padding(
              padding: const EdgeInsets.only(left: 18, right: 10),
              child: SvgPicture.asset(
                widget.iconPath,
                width: 20,
                height: 20,
                colorFilter: ColorFilter.mode(
                  focusNode.hasFocus ? AppColor.primary : AppColor.muted,
                  BlendMode.srcIn,
                ),
              ),
            ),
            prefixIconConstraints: const BoxConstraints(minHeight: 54),
            suffixIcon: widget.isPassword
                ? IconButton(
                    tooltip: hidePassword ? 'Show password' : 'Hide password',
                    onPressed: () {
                      setState(() {
                        hidePassword = !hidePassword;
                      });
                    },
                    icon: SvgPicture.asset('assets/icons/eye.svg'),
                  )
                : null,
          ),
        ),
      ],
    );
  }
}
