import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/core/utils/url_helper.dart';
import 'package:pf/models/project.dart';

/// 프로젝트 상세 정보를 표시하는 반응형 모달 다이얼로그입니다.
class ProjectDetailModal extends StatelessWidget {
  const ProjectDetailModal({
    super.key,
    required this.project,
  });

  final Project project;

  static Future<void> show(BuildContext context, Project project) {
    return showDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierColor: Colors.black.withValues(alpha: 0.65),
      builder: (_) => ProjectDetailModal(project: project),
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final screenWidth = MediaQuery.sizeOf(context).width;
    final isNarrow = screenWidth < 520;
    final hasAsset =
        project.thumbnailAsset != null && project.thumbnailAsset!.isNotEmpty;

    return Dialog(
      backgroundColor: colors.surface,
      insetPadding: EdgeInsets.symmetric(
        horizontal: isNarrow ? 16 : 32,
        vertical: 28,
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(24),
        side: BorderSide(color: colors.border),
      ),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 720),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(23),
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                // 상단 배너
                AspectRatio(
                  aspectRatio: isNarrow ? 16 / 9 : 21 / 9,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      if (hasAsset)
                        Image.asset(
                          project.thumbnailAsset!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => _ModalGradientBanner(
                            project: project,
                          ),
                        )
                      else
                        _ModalGradientBanner(project: project),
                      Positioned(
                        top: 14,
                        right: 14,
                        child: IconButton(
                          key: const Key('modal-close-button'),
                          tooltip: '닫기',
                          onPressed: () => Navigator.of(context).pop(),
                          style: IconButton.styleFrom(
                            backgroundColor: Colors.black.withValues(
                              alpha: 0.45,
                            ),
                            foregroundColor: Colors.white,
                          ),
                          icon: const Icon(Icons.close_rounded, size: 22),
                        ),
                      ),
                    ],
                  ),
                ),

                Padding(
                  padding: EdgeInsets.all(isNarrow ? 20 : 28),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 타이틀 & 메타 배지
                      Text(
                        project.title,
                        style: TextStyle(
                          fontSize: isNarrow ? 24 : 28,
                          fontWeight: FontWeight.w800,
                          color: colors.textPrimary,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        project.tagline,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: colors.accent,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          _MetaPill(
                            icon: Icons.devices_rounded,
                            label: project.platform.label,
                          ),
                          if (project.hasLiveUrl)
                            _MetaPill(
                              icon: Icons.public_rounded,
                              label: 'Live Web 제공',
                              accentColor: colors.liveBadge,
                            ),
                          if (project.period != null &&
                              project.period!.isNotEmpty)
                            _MetaPill(
                              icon: Icons.calendar_today_rounded,
                              label: project.period!,
                            ),
                          if (project.teamInfo != null &&
                              project.teamInfo!.isNotEmpty)
                            _MetaPill(
                              icon: Icons.group_outlined,
                              label: project.teamInfo!,
                            ),
                          if (project.role != null && project.role!.isNotEmpty)
                            _MetaPill(
                              icon: Icons.badge_outlined,
                              label: project.role!,
                            ),
                        ],
                      ),

                      Divider(height: 32, color: colors.border),

                      // 프로젝트 소개
                      _SectionLabel(label: '프로젝트 소개'),
                      const SizedBox(height: 8),
                      Text(
                        project.description,
                        style: TextStyle(
                          fontSize: 15,
                          height: 1.7,
                          color: colors.textSecondary,
                        ),
                      ),

                      // 주요 기능/기여 (있을 때만 표시)
                      if (project.highlights.isNotEmpty) ...[
                        const SizedBox(height: 24),
                        _SectionLabel(label: '주요 기능 및 기여'),
                        const SizedBox(height: 10),
                        for (final item in project.highlights)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 8),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.only(top: 6),
                                  child: Icon(
                                    Icons.circle,
                                    size: 6,
                                    color: colors.accent,
                                  ),
                                ),
                                const SizedBox(width: 10),
                                Expanded(
                                  child: Text(
                                    item,
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      height: 1.55,
                                      color: colors.textSecondary,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],

                      // Front-end 스택
                      const SizedBox(height: 24),
                      _SectionLabel(label: 'Front-end 기술 스택'),
                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final tech in project.frontendStack)
                            _ModalTechChip(label: tech),
                        ],
                      ),

                      // Back-end 스택 (있을 때만 표시)
                      if (project.backendStack.isNotEmpty) ...[
                        const SizedBox(height: 20),
                        _SectionLabel(label: 'Back-end · Infra'),
                        const SizedBox(height: 10),
                        Wrap(
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final tech in project.backendStack)
                              _ModalTechChip(label: tech),
                          ],
                        ),
                      ],

                      const SizedBox(height: 28),

                      // 하단 액션 버튼
                      _ModalActions(
                        project: project,
                        isNarrow: isNarrow,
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

class _ModalGradientBanner extends StatelessWidget {
  const _ModalGradientBanner({required this.project});

  final Project project;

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
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white.withValues(alpha: 0.16),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.white.withValues(alpha: 0.3)),
          ),
          child: Icon(project.coverIcon, color: Colors.white, size: 38),
        ),
      ),
    );
  }
}

class _SectionLabel extends StatelessWidget {
  const _SectionLabel({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    return Text(
      label,
      style: TextStyle(
        fontSize: 13.5,
        fontWeight: FontWeight.w700,
        letterSpacing: 0.3,
        color: colors.accent,
      ),
    );
  }
}

class _MetaPill extends StatelessWidget {
  const _MetaPill({
    required this.icon,
    required this.label,
    this.accentColor,
  });

  final IconData icon;
  final String label;
  final Color? accentColor;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final fg = accentColor ?? colors.textSecondary;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: (accentColor ?? colors.surfaceElevated).withValues(
          alpha: accentColor != null ? 0.12 : 1.0,
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: accentColor != null
              ? accentColor!.withValues(alpha: 0.4)
              : colors.border,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: fg),
          const SizedBox(width: 6),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: fg,
            ),
          ),
        ],
      ),
    );
  }
}

class _ModalTechChip extends StatelessWidget {
  const _ModalTechChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
      decoration: BoxDecoration(
        color: colors.surfaceElevated,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: colors.border),
      ),
      child: Text(
        label,
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.w600,
          color: colors.textPrimary,
        ),
      ),
    );
  }
}

class _ModalActions extends StatelessWidget {
  const _ModalActions({
    required this.project,
    required this.isNarrow,
  });

  final Project project;
  final bool isNarrow;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    final githubBtn = OutlinedButton.icon(
      onPressed: () => openExternalUrl(context, project.githubUrl),
      style: OutlinedButton.styleFrom(
        foregroundColor: colors.textPrimary,
        side: BorderSide(color: colors.border),
        backgroundColor: colors.surfaceElevated,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      icon: const Icon(Icons.code_rounded, size: 19),
      label: const Text(
        'GitHub 소스코드',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    );

    if (!project.hasLiveUrl) {
      return SizedBox(width: double.infinity, child: githubBtn);
    }

    final liveBtn = FilledButton.icon(
      onPressed: () => openExternalUrl(context, project.liveUrl!),
      style: FilledButton.styleFrom(
        backgroundColor: colors.accent,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 18),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
      ),
      icon: const Icon(Icons.open_in_new_rounded, size: 19),
      label: const Text(
        '라이브 웹 열기',
        style: TextStyle(fontWeight: FontWeight.w700),
      ),
    );

    if (isNarrow) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          liveBtn,
          const SizedBox(height: 10),
          githubBtn,
        ],
      );
    }

    return Row(
      children: [
        Expanded(child: githubBtn),
        const SizedBox(width: 12),
        Expanded(child: liveBtn),
      ],
    );
  }
}
