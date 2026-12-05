import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';

/// 화면 배경에 은은한 깊이감을 더하는 비간섭형 Radial Glow 배경입니다.
class AmbientBackground extends StatelessWidget {
  const AmbientBackground({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final size = MediaQuery.sizeOf(context);

    return IgnorePointer(
      child: Stack(
        children: [
          Positioned(
            top: -160,
            right: -120,
            child: _GlowOrb(
              diameter: size.width < 768 ? 360 : 560,
              color: colors.accent.withValues(
                alpha: colors.isDark ? 0.11 : 0.08,
              ),
            ),
          ),
          Positioned(
            top: 320,
            left: -180,
            child: _GlowOrb(
              diameter: size.width < 768 ? 320 : 480,
              color: colors.accentSecondary.withValues(
                alpha: colors.isDark ? 0.09 : 0.07,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _GlowOrb extends StatelessWidget {
  const _GlowOrb({required this.diameter, required this.color});

  final double diameter;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: diameter,
      height: diameter,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: RadialGradient(
          colors: [color, color.withValues(alpha: 0)],
          stops: const [0.0, 1.0],
        ),
      ),
    );
  }
}
