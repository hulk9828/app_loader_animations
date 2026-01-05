import 'package:app_loader_animations/app_loader_animations.dart';
import 'package:flutter/material.dart';

class SlideZoomImage extends StatefulWidget {
  final String image;
  final double width;
  final double height;

  const SlideZoomImage({
    super.key,
    required this.image,
    this.width = 150,
    this.height = 100,
  });

  @override
  State<SlideZoomImage> createState() => _SlideZoomImageState();
}

class _SlideZoomImageState extends State<SlideZoomImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slide;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);

    _slide = Tween(
      begin: const Offset(-1, 0),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _scale = Tween(begin: 1.0, end: 1.1).animate(_controller);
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
