import 'package:material_ui/material_ui.dart';

import '../theme/app_color.dart';

// White card with a cream border and the "3D" shadow from the design
class MyCard extends StatelessWidget {
  const MyCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(16),
    this.radius = 22,
  });

  final Widget child;
  final EdgeInsets padding;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: const EdgeInsets.only(bottom: 5),
      padding: padding,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(radius),
        border: Border.all(color: AppColor.border, width: 2),
        boxShadow: const [
          BoxShadow(color: AppColor.border, offset: Offset(0, 5)),
        ],
      ),
      child: child,
    );
  }
}
