import 'package:flutter/material.dart';

class FloatingAnimationComponent extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final double distance;
  final Curve curve;

  const FloatingAnimationComponent({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 1800),
    this.distance = 12.0,
    this.curve = Curves.easeInOut,
  });

  @override
  State<FloatingAnimationComponent> createState() =>
      _FloatingAnimationComponentState();
}

class _FloatingAnimationComponentState extends State<FloatingAnimationComponent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _animation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _animation = Tween<double>(
      begin: 0,
      end: -widget.distance,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );

    _controller.repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _animation,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _animation.value),
          child: child,
        );
      },
      child: widget.child,
    );
  }
}

/*

FloatingAnimationComponent(
  // duration: const Duration(milliseconds: 1800), // অপশনাল
  // distance: 12.0,                               // অপশনাল (কতটুকু উপরে-নিচে উঠবে)
  // curve: Curves.easeInOut,                      // অপশনাল
  child: Image.asset(Assets.image.appLogo3.path),
)

*/