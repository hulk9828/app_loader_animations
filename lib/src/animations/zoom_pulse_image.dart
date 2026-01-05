import 'package:app_loader_animations/app_loader_animations.dart';
import 'package:flutter/material.dart';

class ZoomPulseImage extends StatefulWidget {
  final String image;
  final double width;
  final double height;

  const ZoomPulseImage({
    super.key,
    required this.image,
    this.width = 150,
    this.height = 100,
  });

  @override
  State<ZoomPulseImage> createState() => _ZoomPulseImageState();
}

class _ZoomPulseImageState extends State<ZoomPulseImage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scale;
  late Animation<double> _opacity;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat(reverse: true);

    _scale = Tween(
      begin: 1.0,
      end: 1.1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));

    _opacity = Tween(
      begin: 0.5,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeInOut));
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (_, __) {
        return Opacity(
          opacity: _opacity.value,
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
      },
    );
  }
}
