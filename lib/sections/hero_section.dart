import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/core/utils/url_helper.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/widgets/section_container.dart';

/// 첫 화면에서 개발자 포지셔닝과 핵심 CTA를 전달하는 Hero 섹션입니다.
class HeroSection extends StatelessWidget {
  const HeroSection({
    super.key,
    required this.onTapProjects,
    required this.onTapContact,
  });

  final VoidCallback onTapProjects;
  final VoidCallback onTapContact;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isDesktop = width >= 960;
    final isMobile = width < 768;

    return SectionContainer(
      padding: EdgeInsets.only(
        top: isMobile ? 104 : 132,
        bottom: isMobile ? 56 : 84,
      ),
      child: isDesktop
          ? Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  flex: 12,
                  child: _HeroIntro(
                    isMobile: isMobile,
                    onTapProjects: onTapProjects,
                    onTapContact: onTapContact,
                  ),
                ),
                const SizedBox(width: 48),
                const Expanded(
                  flex: 9,
                  child: _HeroSpotlightCard(),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _HeroIntro(
                  isMobile: isMobile,
                  onTapProjects: onTapProjects,
                  onTapContact: onTapContact,
                ),
                const SizedBox(height: 36),
                const _HeroSpotlightCard(),
              ],
            ),
    );
  }
}

class _HeroIntro extends StatelessWidget {
  const _HeroIntro({
    required this.isMobile,
    required this.onTapProjects,
    required this.onTapContact,
  });

  final bool isMobile;
  final VoidCallback onTapProjects;
  final VoidCallback onTapContact;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final profile = PortfolioData.profile;
    final titleSize = isMobile ? 36.0 : 52.0;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 상태 배지
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: colors.border),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: colors.liveBadge,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  profile.badgeText,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: colors.textPrimary,
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),

        // 그라디언트 헤드라인
        ShaderMask(
          shaderCallback: (bounds) => LinearGradient(
            colors: [colors.textPrimary, colors.accent],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ).createShader(bounds),
          child: Text(
            '${profile.headlineLead} ${profile.headlineAccent}',
            style: TextStyle(
              fontSize: titleSize,
              fontWeight: FontWeight.w800,
              height: 1.18,
              letterSpacing: -1.2,
              color: Colors.white,
            ),
          ),
        ),
        const SizedBox(height: 20),

        // 소개 문구
        ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 580),
          child: Text(
            profile.bio,
            style: TextStyle(
              fontSize: isMobile ? 15.5 : 17,
              height: 1.7,
              color: colors.textSecondary,
            ),
          ),
        ),
        const SizedBox(height: 32),

        // CTA 버튼 그룹
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: onTapProjects,
              style: FilledButton.styleFrom(
                backgroundColor: colors.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.apps_rounded, size: 19),
              label: const Text(
                '프로젝트 보기',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onTapContact,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.textPrimary,
                backgroundColor: colors.surface.withValues(alpha: 0.7),
                side: BorderSide(color: colors.border),
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 16,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.mail_outline_rounded, size: 19),
              label: const Text(
                '연락하기',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
              ),
            ),
            if (profile.resumeUrl != null &&
                profile.resumeUrl!.trim().isNotEmpty)
              OutlinedButton.icon(
                onPressed: () => openExternalUrl(context, profile.resumeUrl!),
                style: OutlinedButton.styleFrom(
                  foregroundColor: colors.accent,
                  side: BorderSide(
                    color: colors.accent.withValues(alpha: 0.45),
                  ),
                  padding: const EdgeInsets.symmetric(
                    horizontal: 20,
                    vertical: 16,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                  ),
                ),
                icon: const Icon(Icons.description_outlined, size: 19),
                label: const Text(
                  '이력서',
                  style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15),
                ),
              ),
          ],
        ),
        const SizedBox(height: 28),

        // 소셜 퀵 링크
        Wrap(
          spacing: 12,
          runSpacing: 10,
          children: [
            _QuickSocialLink(
              icon: Icons.code_rounded,
              label: 'GitHub',
              onTap: () => openExternalUrl(context, profile.githubUrl),
            ),
            _QuickSocialLink(
              icon: Icons.article_outlined,
              label: 'Tech Blog',
              onTap: () => openExternalUrl(context, profile.blogUrl),
            ),
            _QuickSocialLink(
              icon: Icons.alternate_email_rounded,
              label: profile.email,
              onTap: () => openExternalUrl(context, 'mailto:${profile.email}'),
            ),
          ],
        ),
      ],
    );
  }
}

class _QuickSocialLink extends StatelessWidget {
  const _QuickSocialLink({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(10),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: colors.textMuted),
            const SizedBox(width: 6),
            Text(
              label,
              style: TextStyle(
                fontSize: 13.5,
                fontWeight: FontWeight.w500,
                color: colors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _HeroSpotlightCard extends StatelessWidget {
  const _HeroSpotlightCard();

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final liveCount = PortfolioData.projects.where((p) => p.hasLiveUrl).length;

    return Container(
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: colors.border),
        boxShadow: [
          BoxShadow(
            color: colors.accent.withValues(alpha: colors.isDark ? 0.08 : 0.06),
            blurRadius: 36,
            offset: const Offset(0, 14),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 윈도우 헤더 바
          Row(
            children: [
              const _WindowDot(color: Color(0xFFEF4444)),
              const SizedBox(width: 6),
              const _WindowDot(color: Color(0xFFF59E0B)),
              const SizedBox(width: 6),
              const _WindowDot(color: Color(0xFF10B981)),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  'developer_profile.dart',
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 12,
                    color: colors.textMuted,
                    fontFamilyFallback: const ['JetBrains Mono', 'monospace'],
                  ),
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                decoration: BoxDecoration(
                  color: colors.accent.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  'Flutter Web',
                  style: TextStyle(
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                    color: colors.accent,
                  ),
                ),
              ),
            ],
          ),
          Divider(height: 28, color: colors.border),

          // 코드 스타일 요약 블록
          _CodeLine(
            keyword: 'class ',
            identifier: 'Developer',
            suffix: ' {',
            colors: colors,
          ),
          const SizedBox(height: 8),
          _CodeProperty(
            name: 'name',
            value: "'${PortfolioData.profile.name}'",
            colors: colors,
          ),
          _CodeProperty(
            name: 'focus',
            value: "['Flutter', 'Mobile', 'Web']",
            colors: colors,
          ),
          _CodeProperty(
            name: 'backend',
            value: "['Firebase', 'Supabase']",
            colors: colors,
          ),
          _CodeProperty(
            name: 'builtWith',
            value: "'Flutter Web + GitHub Pages'",
            colors: colors,
          ),
          const SizedBox(height: 4),
          Text(
            '}',
            style: TextStyle(
              fontSize: 13.5,
              color: colors.textMuted,
              fontFamilyFallback: const ['JetBrains Mono', 'monospace'],
            ),
          ),

          const SizedBox(height: 20),

          // 하단 미니 요약 바
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: colors.surfaceElevated,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: colors.border),
            ),
            child: Row(
              children: [
                Expanded(
                  child: _MiniMetric(
                    value: '${PortfolioData.projects.length}개',
                    label: '구축 프로젝트',
                  ),
                ),
                Container(width: 1, height: 28, color: colors.border),
                Expanded(
                  child: _MiniMetric(
                    value: '$liveCount개',
                    label: '라이브 서비스',
                  ),
                ),
                Container(width: 1, height: 28, color: colors.border),
                const Expanded(
                  child: _MiniMetric(
                    value: 'Flutter',
                    label: '주력 프레임워크',
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _WindowDot extends StatelessWidget {
  const _WindowDot({required this.color});

  final Color color;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 10,
      height: 10,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}

class _CodeLine extends StatelessWidget {
  const _CodeLine({
    required this.keyword,
    required this.identifier,
    required this.suffix,
    required this.colors,
  });

  final String keyword;
  final String identifier;
  final String suffix;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    return Text.rich(
      TextSpan(
        style: const TextStyle(
          fontSize: 13.5,
          fontFamilyFallback: ['JetBrains Mono', 'monospace'],
        ),
        children: [
          TextSpan(
            text: keyword,
            style: TextStyle(
              color: colors.accentSecondary,
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(
            text: identifier,
            style: TextStyle(
              color: colors.accent,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextSpan(
            text: suffix,
            style: TextStyle(color: colors.textMuted),
          ),
        ],
      ),
    );
  }
}

class _CodeProperty extends StatelessWidget {
  const _CodeProperty({
    required this.name,
    required this.value,
    required this.colors,
  });

  final String name;
  final String value;
  final PortfolioColors colors;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16, bottom: 6),
      child: Text.rich(
        TextSpan(
          style: const TextStyle(
            fontSize: 13,
            height: 1.5,
            fontFamilyFallback: ['JetBrains Mono', 'monospace'],
          ),
          children: [
            TextSpan(
              text: 'final ',
              style: TextStyle(color: colors.accentSecondary),
            ),
            TextSpan(
              text: '$name = ',
              style: TextStyle(color: colors.textPrimary),
            ),
            TextSpan(
              text: '$value;',
              style: TextStyle(color: colors.liveBadge),
            ),
          ],
        ),
      ),
    );
  }
}

class _MiniMetric extends StatelessWidget {
  const _MiniMetric({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          value,
          style: TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.w800,
            color: colors.accent,
          ),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 11.5,
            color: colors.textSecondary,
          ),
        ),
      ],
    );
  }
}
