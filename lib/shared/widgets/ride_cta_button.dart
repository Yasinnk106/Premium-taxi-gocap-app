import 'package:flutter/material.dart';
import 'package:taxi_service/core/theme/app_palette.dart';

class RideCtaButton extends StatelessWidget {
  const RideCtaButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.subtitle,
    this.trailingValue,
    this.leadingIcon = Icons.local_taxi_rounded,
  });

  final String label;
  final String? subtitle;
  final String? trailingValue;
  final IconData leadingIcon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final enabled = onPressed != null;

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 180),
      opacity: enabled ? 1 : 0.45,
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(30),
          child: Ink(
            height: 82,
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              gradient: AppPalette.buttonGradient,
              borderRadius: BorderRadius.circular(30),
              border: Border.all(
                color: AppPalette.primary.withValues(alpha: 0.22),
              ),
              boxShadow: [
                BoxShadow(
                  color: AppPalette.primary.withValues(alpha: 0.22),
                  blurRadius: 24,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned.fill(
                  child: IgnorePointer(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        gradient: LinearGradient(
                          colors: [
                            Colors.white.withValues(alpha: 0.18),
                            Colors.transparent,
                            Colors.transparent,
                          ],
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0, 0.3, 1],
                        ),
                      ),
                    ),
                  ),
                ),
                Row(
                  children: [
                    Container(
                      width: 52,
                      height: 52,
                      decoration: BoxDecoration(
                        color: AppPalette.background.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: AppPalette.background.withValues(alpha: 0.08),
                        ),
                      ),
                      child: Icon(
                        leadingIcon,
                        color: AppPalette.background,
                        size: 24,
                      ),
                    ),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            label,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.titleLarge
                                ?.copyWith(
                                  color: AppPalette.background,
                                  fontWeight: FontWeight.w800,
                                ),
                          ),
                          if (subtitle != null || trailingValue != null) ...[
                            const SizedBox(height: 3),
                            Text(
                              [subtitle, trailingValue]
                                  .whereType<String>()
                                  .where((value) => value.trim().isNotEmpty)
                                  .join('  •  '),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(context).textTheme.bodySmall
                                  ?.copyWith(
                                    color: AppPalette.background.withValues(
                                      alpha: 0.72,
                                    ),
                                    letterSpacing: 0.08,
                                  ),
                            ),
                          ],
                        ],
                      ),
                    ),
                    const SizedBox(width: 12),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppPalette.background,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Icon(
                        Icons.arrow_forward_rounded,
                        color: AppPalette.primaryDeep,
                        size: 20,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
