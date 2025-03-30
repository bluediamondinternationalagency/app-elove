import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

class AnimatedSvgWidget extends StatefulWidget {
  final String svg;
  const AnimatedSvgWidget({super.key, required this.svg});

  @override
  State<AnimatedSvgWidget> createState() => _AnimatedSvgWidgetState();
}

class _AnimatedSvgWidgetState extends State<AnimatedSvgWidget>  with SingleTickerProviderStateMixin  {

  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _zoomOutAnimation;
  late Animation<double> _zoomInAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      duration: const Duration(seconds: 4),
      vsync: this,
    )..addListener(() {
      setState(() {});
    });

    // Sliding animation from bottom center to middle
    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: const Offset(0, 0),
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
      ),
    );

    // Zoom out animation
    _zoomOutAnimation = Tween<double>(
      begin: 1.0,
      end: 3.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 0.75, curve: Curves.easeOut),
      ),
    );

    // Zoom in animation until vanish
    _zoomInAnimation = Tween<double>(
      begin: 3.0,
      end: 0.0,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.75, 1.0, curve: Curves.easeIn),
      ),
    );

    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height(context),
      width: width(context),
      color: Colors.black.withOpacity(0.75),
      child: Stack(
        children: [
          SlideTransition(
            position: _slideAnimation,
            child: Center(
              child: Transform.scale(
                scale: _controller.value < 0.75
                    ? _zoomOutAnimation.value
                    : _zoomInAnimation.value,
                child: SvgPicture.asset(
                  widget.svg, // Replace with your SVG asset path
                  width: 50,
                  height: 50,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
