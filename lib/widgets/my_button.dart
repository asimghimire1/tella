import 'package:material_ui/material_ui.dart';

import '../theme/app_color.dart';

enum MyButtonType {
  primary(AppColor.primary, AppColor.primaryDark, Colors.white),
  white(Colors.white, AppColor.borderDark, AppColor.ink),
  yellow(AppColor.yellow, AppColor.yellowDark, AppColor.ink);

  const MyButtonType(this.color, this.shadowColor, this.textColor);
  final Color color;
  final Color shadowColor;
  final Color textColor;
}

// Big rounded button with the "3D" shadow from the design
class MyButton extends StatelessWidget {
  const MyButton({
    super.key,
    required this.text,
    required this.onPressed,
    this.type = MyButtonType.primary,
    this.icon,
    this.isSmall = false,
  });

  final String text;
  final VoidCallback onPressed;
  final MyButtonType type;
  final Widget? icon;
  final bool isSmall;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      child: GestureDetector(
        onTap: onPressed,
        child: Container(
          width: double.infinity,
          // leaves room for the shadow, which is drawn outside the box
          margin: const EdgeInsets.only(bottom: 5),
          padding: EdgeInsets.symmetric(vertical: isSmall ? 13 : 16),
          decoration: BoxDecoration(
            color: type.color,
            borderRadius: BorderRadius.circular(18),
            border: type == MyButtonType.white
                ? Border.all(color: AppColor.borderDark, width: 2)
                : null,
            boxShadow: [
              BoxShadow(color: type.shadowColor, offset: const Offset(0, 5)),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (icon != null) ...[icon!, const SizedBox(width: 10)],
              Flexible(
                child: Text(
                  text,
                  style: TextStyle(
                    fontFamily: 'Fredoka',
                    fontSize: isSmall ? 17 : 18,
                    fontWeight: FontWeight.w600,
                    height: 1.21,
                    color: type.textColor,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
