import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

// Story picture with rounded corners, cropped to fill the given size
class StoryCover extends StatelessWidget {
  const StoryCover({
    super.key,
    required this.path,
    required this.height,
    this.width = double.infinity,
    this.radius = 14,
  });

  final String path;
  final double height;
  final double width;
  final double radius;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(radius),
      child: SizedBox(
        width: width,
        height: height,
        child: FittedBox(
          fit: BoxFit.cover,
          clipBehavior: Clip.hardEdge,
          child: SvgPicture.asset(path),
        ),
      ),
    );
  }
}
