import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';

/// 섹션 상단에 공통으로 사용하는 번호 인덱스 + 제목 + 설명 헤더입니다.
class SectionHeader extends StatelessWidget {
  const SectionHeader({
    super.key,
    required this.eyebrow,
    required this.title,
    required this.subtitle,
  });

  final String eyebrow;
  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
          decoration: BoxDecoration(
            color: colors.accent.withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: colors.accent.withValues(alpha: 0.24)),
          ),
          child: Text(
            eyebrow,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.2,
              color: colors.accent,
              fontFamilyFallback: const ['JetBrains Mono', 'monospace'],
            ),
          ),
        ),
        const SizedBox(height: 14),
        Text(
          title,
          style: TextStyle(
            fontSize: isMobile ? 26 : 32,
            fontWeight: FontWeight.w800,
            letterSpacing: -0.6,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          subtitle,
          style: TextStyle(
            fontSize: isMobile ? 14.5 : 16,
            height: 1.6,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
