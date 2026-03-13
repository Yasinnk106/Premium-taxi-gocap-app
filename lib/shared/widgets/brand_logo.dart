import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class BrandLogo extends StatelessWidget {
  const BrandLogo({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final emblemSize = compact ? 26.0 : 36.0;

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SvgPicture.asset(
          'assets/images/gocap_emblem.svg',
          width: emblemSize,
          height: emblemSize,
        ),
        const SizedBox(width: 10),
        Text(
          'GOCAP',
          style: GoogleFonts.sora(
            fontSize: compact ? 16 : 20,
            letterSpacing: compact ? 4.2 : 5.2,
            fontWeight: FontWeight.w700,
            color: AppPalette.ink,
          ),
        ),
      ],
    );
  }
}
