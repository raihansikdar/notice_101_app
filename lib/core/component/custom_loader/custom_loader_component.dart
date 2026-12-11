
import 'package:notice_101_app/core/core.dart';

/// Rotating app-logo loader for image and content loading states.
class CustomLoaderComponent extends StatefulWidget {
  const CustomLoaderComponent({super.key, this.size = 28});

  final double size;

  @override
  State<CustomLoaderComponent> createState() => _CustomLoaderComponentState();
}

class _CustomLoaderComponentState extends State<CustomLoaderComponent>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return RotationTransition(
      turns: _controller,
      child: Image.asset(
        "Assets.image.redreshIndicatorLogo.path",
        width: widget.size,
        height: widget.size,
        fit: BoxFit.contain,
      ),
    );
  }
}
