import 'package:notice_101_app/core/core.dart';

class CustomBackground extends StatelessWidget {
  final Widget child;
  final Color? backgroundColor;
  final BoxFit fit;
  final double? opacity;
  final String? imagePath;
  final bool applyThemeColor;

  const CustomBackground({
    super.key,
    required this.child,
    this.backgroundColor,
    this.fit = BoxFit.cover,
    this.opacity,
    this.imagePath,
    this.applyThemeColor = true,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    // In light mode, tint the artwork with primary color so it's elegantly visible
    // In dark mode, keep original or subtle white tint
    final Color? tintColor = applyThemeColor
        ? (isDark
              ? Colors.white.withValues(alpha: 0.15)
              : context.colors.primaryColor.withValues(alpha: 0.18))
        : null;

    return Container(
      color: backgroundColor ?? context.colors.backgroundColor,
      width: double.infinity,
      height: double.infinity,
      child: Stack(
        // alignment: Alignment.center,
        children: [
          if (imagePath != null)
            Positioned.fill(
              child: Opacity(
                opacity: opacity ?? 1.0,
                child: Image.asset(
                  imagePath!,
                  fit: fit,
                  color: tintColor,
                  colorBlendMode: tintColor != null ? BlendMode.srcIn : null,
                ),
              ),
            ),
          child,
        ],
      ),
    );
  }
}
