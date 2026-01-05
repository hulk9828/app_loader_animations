import 'package:flutter/material.dart';
import 'animations/zoom_pulse_image.dart';

class AppLoader extends StatelessWidget {
  final String image;
  final double contHeight;
  final double contWidth;
  final Color backgroundColor;

  const AppLoader({
    super.key,
    required this.image,
    this.contHeight = 0,
    this.contWidth = 0,
    this.backgroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: contHeight == 0 ? double.infinity : contHeight,
      width: contWidth == 0 ? double.infinity : contWidth,
      color: backgroundColor,
      child: Center(child: ZoomPulseImage(image: image)),
    );
  }
}
