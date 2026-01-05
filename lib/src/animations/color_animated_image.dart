import 'package:app_loader_animations/app_loader_animations.dart';
import 'package:flutter/material.dart';

class ColorAnimatedImage extends StatefulWidget {
  final String image;
  final double width;
  final double height;
  final Color color;

  const ColorAnimatedImage({
    super.key,
    required this.image,
    this.width = 150,
    this.height = 100,
    this.color = Colors.blue,
  });

  @override
  State<ColorAnimatedImage> createState() => _ColorAnimatedImageState();
}

class _ColorAnimatedImageState extends State<ColorAnimatedImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Color?> _color;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _color = ColorTween(
      begin: Colors.transparent,
      end: widget.color,
    ).animate(_controller);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _color,
      builder: (_, __) {
        return ColorFiltered(
          colorFilter: ColorFilter.mode(_color.value!, BlendMode.srcATop),
          child: CustomImageView(
            imagePath: widget.image,
            width: widget.width,
            height: widget.height,
            fit: BoxFit.contain,
          ),
        );
      },
    );
  }
}
