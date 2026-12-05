import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/widgets/section_container.dart';
import 'package:pf/widgets/section_header.dart';

/// 개발자 소개 및 학력·경험 타임라인을 보여주는 About 섹션입니다.
class AboutSection extends StatelessWidget {
  const AboutSection({super.key});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 900;
    final isMobile = width < 768;

    return SectionContainer(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 44 : 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: '01 / ABOUT & EXPERIENCE',
            title: '소개 및 경험',
            subtitle: '모바일 앱부터 웹까지, 실사용 가능한 서비스를 만들고 개선해 온 기록입니다.',
          ),
          const SizedBox(height: 32),
          isDesktop
              ? const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(flex: 10, child: _AboutPhilosophyCard()),
                    SizedBox(width: 24),
                    Expanded(flex: 12, child: _TimelineCard()),
                  ],
                )
              : const Column(
                  children: [
                    _AboutPhilosophyCard(),
                    SizedBox(height: 20),
                    _TimelineCard(),
                  ],
                ),
        ],
      ),
    );
  }
}

class _AboutPhilosophyCard extends StatelessWidget {
  const _AboutPhilosophyCard();

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final profile = PortfolioData.profile;
    final projectsCount = PortfolioData.projects.length;
    final liveCount = PortfolioData.projects.where((p) => p.hasLiveUrl).length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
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
                child: Icon(
                  Icons.person_outline_rounded,
                  color: colors.accent,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '개발 방향성',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          Text(
            profile.aboutSummary,
            style: TextStyle(
              fontSize: 15,
              height: 1.7,
              color: colors.textSecondary,
            ),
          ),
          const SizedBox(height: 24),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: [
              _StatBadge(
                value: '$projectsCount',
                label: '공개 프로젝트',
              ),
              _StatBadge(
                value: '$liveCount',
                label: '라이브 웹 운영',
              ),
              _StatBadge(
                value: '${PortfolioData.skillGroups.length}',
                label: '기술 영역',
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StatBadge extends StatelessWidget {
  const _StatBadge({
    required this.value,
    required this.label,
  });

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Container(
      constraints: const BoxConstraints(minWidth: 108),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: colors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            value,
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w800,
              color: colors.accent,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 12.5,
              color: colors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

class _TimelineCard extends StatelessWidget {
  const _TimelineCard();

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final entries = PortfolioData.timeline;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(26),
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
                child: Icon(
                  Icons.timeline_rounded,
                  color: colors.accent,
                  size: 21,
                ),
              ),
              const SizedBox(width: 12),
              Text(
                '타임라인',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w700,
                  color: colors.textPrimary,
                ),
              ),
            ],
          ),
          const SizedBox(height: 22),
          for (int i = 0; i < entries.length; i++)
            _TimelineRow(
              entry: entries[i],
              isLast: i == entries.length - 1,
            ),
        ],
      ),
    );
  }
}

class _TimelineRow extends StatelessWidget {
  const _TimelineRow({
    required this.entry,
    required this.isLast,
  });

  final TimelineEntry entry;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Stack(
      children: [
        if (!isLast)
          Positioned(
            left: 4.75,
            top: 20,
            bottom: 0,
            child: Container(
              width: 1.5,
              color: colors.border,
            ),
          ),
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: 11,
              height: 11,
              margin: const EdgeInsets.only(top: 5),
              decoration: BoxDecoration(
                color: colors.accent,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: colors.accent.withValues(alpha: 0.4),
                    blurRadius: 6,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Padding(
                padding: EdgeInsets.only(bottom: isLast ? 0 : 24),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      entry.period,
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                        color: colors.accent,
                        fontFamilyFallback: const ['JetBrains Mono', 'monospace'],
                      ),
                    ),
                    const SizedBox(height: 3),
                    Text(
                      entry.title,
                      style: TextStyle(
                        fontSize: 15.5,
                        fontWeight: FontWeight.w700,
                        color: colors.textPrimary,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      entry.description,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.55,
                        color: colors.textSecondary,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
