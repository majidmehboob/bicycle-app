import 'package:flutter/cupertino.dart';

class AppImage extends StatelessWidget {
  const AppImage({
    super.key,
    required this.iconName,
    this.size,
    this.color,
  });

  final String iconName;
  final Color? color;
  final double? size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
        iconName,
        color: color,
        width: size,
        height: size,
    );
  }
}
