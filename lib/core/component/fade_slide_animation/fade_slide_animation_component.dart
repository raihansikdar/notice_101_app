import 'package:flutter/material.dart';

class FadeSlideAnimationComponent extends StatefulWidget {
  final Widget child;
  final Duration duration;
  final Duration delay;
  final Offset beginOffset;
  final Curve curve;

  const FadeSlideAnimationComponent({
    super.key,
    required this.child,
    this.duration = const Duration(milliseconds: 900),
    this.delay = const Duration(milliseconds: 400),
    this.beginOffset = const Offset(0, 0.25),
    this.curve = Curves.easeOutCubic,
  });

  @override
  State<FadeSlideAnimationComponent> createState() =>
      _FadeSlideAnimationComponentState();
}

class _FadeSlideAnimationComponentState
    extends State<FadeSlideAnimationComponent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fadeAnimation;
  late final Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: widget.duration,
    );

    _fadeAnimation = CurvedAnimation(
      parent: _controller,
      curve: widget.curve,
    );

    _slideAnimation = Tween<Offset>(
      begin: widget.beginOffset,
      end: Offset.zero,
    ).animate(
      CurvedAnimation(
        parent: _controller,
        curve: widget.curve,
      ),
    );

    if (widget.delay == Duration.zero) {
      _controller.forward();
    } else {
      Future.delayed(widget.delay, () {
        if (mounted) {
          _controller.forward();
        }
      });
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fadeAnimation,
      child: SlideTransition(
        position: _slideAnimation,
        child: widget.child,
      ),
    );
  }
}
/*
FadeSlideAnimationComponent(
  delay: const Duration(milliseconds: 350),     // স্ক্রিন লোড হওয়ার একটু পর শুরু হবে
  duration: const Duration(milliseconds: 850),  // স্মুথভাবে ভেসে উঠবে
  beginOffset: const Offset(0, 0.2),            // হালকা নিচ থেকে উপরে উঠবে
  child: CustomContainerComponent(...),
)
*/