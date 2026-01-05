import 'package:app_loader_animations/app_loader_animations.dart';
import 'package:flutter/material.dart';

class PulsingImage extends StatefulWidget {
  final String image;
  final double width;
  final double height;

  const PulsingImage({
    super.key,
    required this.image,
    this.width = 150,
    this.height = 100,
  });

  @override
  State<PulsingImage> createState() => _PulsingImageState();
}

class _PulsingImageState extends State<PulsingImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 1),
    )..repeat(reverse: true);

    _opacity = Tween(begin: 0.4, end: 1.0).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _opacity,
      child: CustomImageView(
        imagePath: widget.image,
        width: widget.width,
        height: widget.height,
        fit: BoxFit.contain,
      ),
    );
  }
}
