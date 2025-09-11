import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ConectarLogo extends StatelessWidget {
  final double size;

  const ConectarLogo({super.key, this.size = 32});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      'assets/icons/logo.svg',
      height: size,
      width: size,
      color: Colors.white,
    );
  }
}
