import 'package:app_loader_animations/app_loader_animations.dart';
import 'package:flutter/material.dart';

class SlideAndZoomImage extends StatefulWidget {
  final String image;
  final double width;
  final double height;

  const SlideAndZoomImage({
    super.key,
    required this.image,
    this.width = 150,
    this.height = 100,
  });

  @override
  State<SlideAndZoomImage> createState() => _SlideAndZoomImageState();
}

class _SlideAndZoomImageState extends State<SlideAndZoomImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();

    _slide = Tween(
      begin: const Offset(-0.2, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _scale = Tween(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return SlideTransition(
      position: _slide,
      child: Transform.scale(
        scale: _scale.value,
        child: CustomImageView(
          imagePath: widget.image,
          width: widget.width,
          height: widget.height,
          fit: BoxFit.contain,
        ),
      ),
    );
  }
}
