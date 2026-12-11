
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomCheckboxComponent extends StatelessWidget {
  final bool? value;
  final ValueChanged<bool>? onChanged;
  final Widget? label;

  final Color? activeColor;
  final Color? checkColor;
  final Color? borderColor;
  final double? size;
  final double? borderRadius;

  CustomCheckboxComponent({
    super.key,
    this.value = false,
    this.onChanged,
    this.label,
    this.activeColor = Colors.blue,
    this.checkColor = Colors.white,
    this.borderColor = Colors.grey,
    double? size,
    double? borderRadius,
  }) : size = size ?? 15.w,
        borderRadius = borderRadius ?? 5.r;

  @override
  Widget build(BuildContext context) {
    final isChecked = value ?? false;
    final effectiveActiveColor = activeColor ?? Colors.blue;
    final effectiveBorderColor = borderColor ?? Colors.grey;
    final effectiveCheckColor = checkColor ?? Colors.white;
    final effectiveSize = size ?? 20.0;
    final effectiveBorderRadius = borderRadius ?? 5.0;

    return InkWell(
      onTap: onChanged == null
          ? null
          : () => onChanged!(!isChecked),
      borderRadius: BorderRadius.circular(8.r),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          AnimatedContainer(
            duration: const Duration(milliseconds: 180),
            width: effectiveSize,
            height: effectiveSize,
            decoration: BoxDecoration(
              color: isChecked
                  ? effectiveActiveColor
                  : Colors.transparent,
              border: Border.all(
                color: isChecked
                    ? effectiveActiveColor
                    : effectiveBorderColor,
                width: 1.5,
              ),
              borderRadius: BorderRadius.circular(
                effectiveBorderRadius,
              ),
            ),
            child: isChecked
                ? Icon(
              Icons.check,
              size: effectiveSize > 6
                  ? effectiveSize - 6
                  : 10,
              color: effectiveCheckColor,
            )
                : null,
          ),
          if (label != null) ...[
            SizedBox(width: 6.w),
            label!,
          ],
        ],
      ),
    );
  }
}
