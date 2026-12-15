import 'package:flutter/material.dart';

class SiteLogo extends StatelessWidget {
  const SiteLogo({super.key, this.height = 52, this.width});

  final double height;
  final double? width;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: 'Halmstads Moské',
      image: true,
      child: Image.asset(
        'assets/images/halmstad-moske-logo.png',
        height: height,
        width: width ?? height * 1.9,
        fit: BoxFit.contain,
        alignment: Alignment.centerLeft,
        filterQuality: FilterQuality.high,
        errorBuilder: (context, error, stackTrace) => const Icon(
          Icons.mosque,
          color: Color(0xFFD4AF37),
          size: 40,
        ),
      ),
    );
  }
}
