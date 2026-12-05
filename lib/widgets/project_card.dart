import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/core/utils/url_helper.dart';
import 'package:pf/models/project.dart';

/// 프로젝트 쇼케이스에서 사용하는 호버 인터랙션 지원 카드 위젯입니다.
class ProjectCard extends StatefulWidget {
  const ProjectCard({
    super.key,
    required this.project,
    required this.onTap,
  });

  final Project project;
  final VoidCallback onTap;

  @override
  State<ProjectCard> createState() => _ProjectCardState();
}

class _ProjectCardState extends State<ProjectCard> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final project = widget.project;
    final stacks = project.allStacks;
    final visibleStacks = stacks.take(4).toList();
    final extraCount = stacks.length - visibleStacks.length;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutCubic,
          transform: Matrix4.translationValues(0, _isHovered ? -4 : 0, 0),
          decoration: BoxDecoration(
            color: colors.surface,
            borderRadius: BorderRadius.circular(22),
            border: Border.all(
              color: _isHovered
                  ? colors.accent.withValues(alpha: 0.65)
                  : colors.border,
              width: 1.2,
            ),
            boxShadow: [
              BoxShadow(
                color: _isHovered
                    ? colors.accent.withValues(alpha: colors.isDark ? 0.14 : 0.1)
                    : Colors.black.withValues(
                        alpha: colors.isDark ? 0.2 : 0.04,
                      ),
                blurRadius: _isHovered ? 28 : 16,
                offset: Offset(0, _isHovered ? 12 : 6),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(21),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // 1. 통일된 16:10 커버 영역 (로컬 에셋 우선, 없으면 브랜딩 커버)
                AspectRatio(
                  aspectRatio: 16 / 10,
                  child: _ProjectCover(
                    project: project,
                    isHovered: _isHovered,
                  ),
                ),

                // 2. 카드 본문
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        project.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 19,
                          fontWeight: FontWeight.w800,
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        project.tagline,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13,
                          fontWeight: FontWeight.w600,
                          color: colors.accent,
                        ),
                      ),
                      const SizedBox(height: 10),
                      Text(
                        project.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 13.5,
                          height: 1.55,
                          color: colors.textSecondary,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: [
                          for (final tech in visibleStacks)
                            _TechChip(label: tech),
                          if (extraCount > 0)
                            _TechChip(label: '+$extraCount', muted: true),
                        ],
                      ),
                      const SizedBox(height: 16),
                      Divider(height: 1, color: colors.border),
                      const SizedBox(height: 12),
                      Row(
                        children: [
                          Text(
                            '자세히 보기',
                            style: TextStyle(
                              fontSize: 13,
                              fontWeight: FontWeight.w600,
                              color: _isHovered
                                  ? colors.accent
                                  : colors.textSecondary,
                            ),
                          ),
                          const SizedBox(width: 4),
                          Icon(
                            Icons.arrow_forward_rounded,
                            size: 15,
                            color: _isHovered
                                ? colors.accent
                                : colors.textSecondary,
                          ),
                          const Spacer(),
                          _QuickActionIcon(
                            tooltip: 'GitHub 저장소 열기',
                            icon: Icons.code_rounded,
                            onTap: () =>
                                openExternalUrl(context, project.githubUrl),
                          ),
                          if (project.hasLiveUrl) ...[
                            const SizedBox(width: 6),
                            _QuickActionIcon(
                              tooltip: '라이브 웹 열기',
                              icon: Icons.open_in_new_rounded,
                              highlighted: true,
                              onTap: () =>
                                  openExternalUrl(context, project.liveUrl!),
                            ),
                          ],
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ProjectCover extends StatelessWidget {
  const _ProjectCover({
    required this.project,
    required this.isHovered,
  });

  final Project project;
  final bool isHovered;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final hasAsset =
        project.thumbnailAsset != null && project.thumbnailAsset!.isNotEmpty;

    return Stack(
      fit: StackFit.expand,
      children: [
        if (hasAsset)
          Image.asset(
            project.thumbnailAsset!,
            fit: BoxFit.cover,
            errorBuilder: (_, _, _) => _GradientCover(
              project: project,
              isHovered: isHovered,
            ),
          )
        else
          _GradientCover(project: project, isHovered: isHovered),

        // 상단 배지 영역 (플랫폼 + Live 여부)
        Positioned(
          top: 12,
          left: 12,
          right: 12,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 5,
                ),
                decoration: BoxDecoration(
                  color: Colors.black.withValues(alpha: 0.45),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.2),
                  ),
                ),
                child: Text(
                  project.platform.label,
                  style: const TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
              ),
              if (project.hasLiveUrl)
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.black.withValues(alpha: 0.55),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(
                      color: colors.liveBadge.withValues(alpha: 0.65),
                    ),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        width: 7,
                        height: 7,
                        decoration: BoxDecoration(
                          color: colors.liveBadge,
                          shape: BoxShape.circle,
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        'Live',
                        style: TextStyle(
                          fontSize: 11.5,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _GradientCover extends StatelessWidget {
  const _GradientCover({
    required this.project,
    required this.isHovered,
  });

  final Project project;
  final bool isHovered;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: project.brandGradient,
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          Positioned(
            right: -24,
            bottom: -24,
            child: Container(
              width: 140,
              height: 140,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.1),
              ),
            ),
          ),
          Positioned(
            left: -20,
            top: 30,
            child: Container(
              width: 90,
              height: 90,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white.withValues(alpha: 0.08),
              ),
            ),
          ),
          Center(
            child: AnimatedScale(
              duration: const Duration(milliseconds: 220),
              scale: isHovered ? 1.07 : 1.0,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 14,
                ),
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: Colors.white.withValues(alpha: 0.28),
                  ),
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(project.coverIcon, color: Colors.white, size: 28),
                    const SizedBox(width: 10),
                    Flexible(
                      child: Text(
                        project.title,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 17,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 0.3,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _TechChip extends StatelessWidget {
  const _TechChip({required this.label, this.muted = false});

  final String label;
  final bool muted;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: colors.border),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 11.5,
          fontWeight: FontWeight.w600,
          color: muted ? colors.textMuted : colors.textSecondary,
        ),
      ),
    );
  }
}

class _QuickActionIcon extends StatelessWidget {
  const _QuickActionIcon({
    required this.tooltip,
    required this.icon,
    required this.onTap,
    this.highlighted = false,
  });

  final String tooltip;
  final IconData icon;
  final VoidCallback onTap;
  final bool highlighted;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Tooltip(
      message: tooltip,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(9),
        child: Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: highlighted
                ? colors.accent.withValues(alpha: 0.12)
                : colors.surfaceElevated,
            borderRadius: BorderRadius.circular(9),
            border: Border.all(
              color: highlighted
                  ? colors.accent.withValues(alpha: 0.4)
                  : colors.border,
            ),
          ),
          child: Icon(
            icon,
            size: 16,
            color: highlighted ? colors.accent : colors.textSecondary,
          ),
        ),
      ),
    );
  }
}
