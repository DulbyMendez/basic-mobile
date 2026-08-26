import 'package:flutter/material.dart';
import 'package:basic_mobile/core/styles/app_colors.dart';
import 'package:flutter_svg/svg.dart';


class AppButton extends StatelessWidget {
  final String label;
  final VoidCallback? onPressed;
  final Color? colorProps;
  final Color? textColor;
  final bool isPrimary;
  final double sizeFont;
  final String? iconAsset;

  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.colorProps,
    this.isPrimary = true,
    this.textColor,
    this.sizeFont = 16,
    this.iconAsset
  });

  @override
  Widget build(BuildContext context) {
    const firstShadowColor = AppColors.primary;

    // Construimos el widget para el ícono (si iconAsset != null)
    Widget? iconWidget;
    if (iconAsset != null) {
      // Verifica la extensión para decidir si es PNG o SVG
      if (iconAsset!.toLowerCase().endsWith('.svg')) {
        iconWidget = SvgPicture.asset(
          iconAsset!,
          width: 24,
          height: 24,
        );
      } else {
        // Asumimos que es PNG (o JPG, etc.)
        iconWidget = Image.asset(
          iconAsset!,
          width: 24,
          height: 24,
        );
      }
    }

    return SizedBox(
      width: double.infinity,
      child: DecoratedBox(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),

            boxShadow:[
              BoxShadow(
                color: firstShadowColor,
                offset: const Offset(0, 2),
                blurRadius: 8,
                spreadRadius: 0,
              )
            ]
        ),

        child: ElevatedButton(
          onPressed: onPressed,
          style: ElevatedButton.styleFrom(
            backgroundColor: colorProps ?? (isPrimary ? AppColors.primary : AppColors.secondary),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
            elevation: 0,
            shadowColor: Colors.transparent
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              if(iconWidget != null)...[
                iconWidget,
                const SizedBox(width: 20,)
              ],
              Text(
                label,
                style: TextStyle(
                  fontFamily: "Poppins",
                  fontSize: sizeFont,
                  color: textColor ?? (isPrimary ? AppColors.white : AppColors.textSecondary),
                  fontWeight: FontWeight.bold,
                ),
              ),

            ],
          )
        ),
      )
    );
  }
}
