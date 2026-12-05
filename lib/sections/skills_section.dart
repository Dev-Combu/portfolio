import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/widgets/section_container.dart';
import 'package:pf/widgets/section_header.dart';

/// 카테고리별 기술 스택과 주력 기술을 구분해 보여주는 Skills 섹션입니다.
class SkillsSection extends StatelessWidget {
  const SkillsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 768;
    final groups = PortfolioData.skillGroups;

    return SectionContainer(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 44 : 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: '02 / TECH STACK',
            title: '기술 스택',
            subtitle: '주력으로 활용하는 기술(강조 표시)과 프로젝트에서 경험한 도구들입니다.',
          ),
          const SizedBox(height: 32),
          LayoutBuilder(
            builder: (context, constraints) {
              final columns = constraints.maxWidth >= 760 ? 2 : 1;
              const spacing = 20.0;
              final cardWidth = columns == 1
                  ? constraints.maxWidth
                  : (constraints.maxWidth - spacing) / 2;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final group in groups)
                    SizedBox(
                      width: cardWidth,
                      child: _SkillGroupCard(group: group),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );
  }
}

class _SkillGroupCard extends StatelessWidget {
  const _SkillGroupCard({required this.group});

  final SkillGroup group;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: colors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(group.icon, color: colors.accent, size: 20),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      group.title,
                      style: TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      group.subtitle,
                      style: TextStyle(
                        fontSize: 12.5,
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final item in group.items) _SkillBadge(item: item),
            ],
          ),
        ],
      ),
    );
  }
}

class _SkillBadge extends StatelessWidget {
  const _SkillBadge({required this.item});

  final SkillItem item;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: item.isCore
            ? colors.accent.withValues(alpha: 0.12)
            : colors.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(
          color: item.isCore
              ? colors.accent.withValues(alpha: 0.45)
              : colors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (item.isCore) ...[
            Container(
              width: 6,
              height: 6,
              decoration: BoxDecoration(
                color: colors.accent,
                shape: BoxShape.circle,
              ),
            ),
            const SizedBox(width: 7),
          ],
          Text(
            item.name,
            style: TextStyle(
              fontSize: 13,
              fontWeight: item.isCore ? FontWeight.w700 : FontWeight.w500,
              color: item.isCore ? colors.accent : colors.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
