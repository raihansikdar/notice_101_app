import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PulsingDotComponent extends StatefulWidget {
  final Color? color;
  final double? size;

  const PulsingDotComponent({
    super.key,
    this.color,
    this.size,
  });

  @override
  State<PulsingDotComponent> createState() => _PulsingDotComponentState();
}

class _PulsingDotComponentState extends State<PulsingDotComponent> with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    )..repeat(reverse: true); // smooth on-off/pulse fade effect

    _animation = Tween<double>(begin: 0.2, end: 1.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final dotSize = widget.size ?? 8.w;
    final dotColor = widget.color ?? Colors.green;

    return FadeTransition(
      opacity: _animation,
      child: Container(
        height: dotSize,
        width: dotSize,
        decoration: BoxDecoration(
          color: dotColor,
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: dotColor.withValues(alpha: 0.95),
              blurRadius: 4.r,
              spreadRadius: 1.r,
            ),
          ],
        ),
      ),
    );
  }
}