
import '../function/gap.dart';
import '../../theme/app_colors.dart';
import 'package:flutter/material.dart';

class CustomButton extends StatelessWidget {
  final double elevation;
  final VoidCallback onPressed;
  final Widget child;
  final Gradient? gradient;
  final double? width;
  final double? height;
  final BorderSide border;
  final double borderRadius;
  final bool disable;
  final Color? foregroundColor;
  final Color? backgroundColor;
  final Color? splashColor;

  const CustomButton({
    super.key,
    required this.onPressed,
    required this.child,
    this.foregroundColor,
    this.backgroundColor,
    this.splashColor,
    this.gradient,
    this.width,
    this.height,
    this.disable = false,
    this.border = BorderSide.none,
    this.borderRadius = 12.0,
    this.elevation = 0,
  });

  CustomButton copyWith({
    Color? color,
    DecorationImage? image,
    BorderSide? border,
    double? borderRadius,
    List<BoxShadow>? boxShad,
    Gradient? gradient,
    BlendMode? backgroundBlendMode,
    BoxShape? shape,
    double? elevation,
  }) {
    return CustomButton(onPressed: onPressed, child: child);
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width,
      height: height,
      child: MaterialButton(
        padding: gapZero,
        visualDensity: VisualDensity.compact,
        splashColor:
            splashColor ?? Theme.of(context).primaryColor.withOpacity(0.5),
        shape: RoundedRectangleBorder(
          side: border,
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        disabledColor: Theme.of(context).disabledColor,
        disabledTextColor: Theme.of(context).colorScheme.scrim.withOpacity(0.5),
        onPressed: disable ? null : onPressed,
        elevation: elevation,
        color:
            disable
                ? Theme.of(context).disabledColor
                : backgroundColor ?? Colors.transparent,
        textColor:
            disable
                ? Theme.of(context).hintColor.withOpacity(0.5)
                : foregroundColor ?? AppColors.sufaceLight,
        child: Ink(
          width: width,
          height: height,
          decoration: BoxDecoration(
            gradient: disable ? null : gradient,
            color: disable ? Theme.of(context).disabledColor : backgroundColor,
            borderRadius: BorderRadius.circular(borderRadius),
          ),
          child: Center(child: child),
        ),
      ),
    );
  }
}
