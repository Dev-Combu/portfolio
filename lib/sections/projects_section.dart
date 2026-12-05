import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/models/project.dart';
import 'package:pf/widgets/project_card.dart';
import 'package:pf/widgets/project_detail_modal.dart';
import 'package:pf/widgets/section_container.dart';
import 'package:pf/widgets/section_header.dart';

/// 프로젝트 필터 옵션입니다.
enum ProjectFilter {
  all('전체'),
  live('Live Web'),
  flutter('Flutter'),
  reactNative('React Native'),
  swift('Swift');

  const ProjectFilter(this.label);

  final String label;

  bool matches(Project project) {
    return switch (this) {
      ProjectFilter.all => true,
      ProjectFilter.live => project.hasLiveUrl,
      ProjectFilter.flutter => project.platform == ProjectPlatform.flutter,
      ProjectFilter.reactNative =>
        project.platform == ProjectPlatform.reactNative,
      ProjectFilter.swift => project.platform == ProjectPlatform.swift,
    };
  }
}

/// 모든 프로젝트를 통합 쇼케이스 형태로 보여주고 필터링하는 Projects 섹션입니다.
class ProjectsSection extends StatefulWidget {
  const ProjectsSection({super.key});

  @override
  State<ProjectsSection> createState() => _ProjectsSectionState();
}

class _ProjectsSectionState extends State<ProjectsSection> {
  ProjectFilter _selectedFilter = ProjectFilter.all;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 768;
    final allProjects = PortfolioData.projects;
    final filtered =
        allProjects.where((p) => _selectedFilter.matches(p)).toList();

    return SectionContainer(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 44 : 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: '03 / PROJECTS',
            title: '프로젝트',
            subtitle: '카드를 클릭하면 상세 소개와 기술 스택, GitHub 및 라이브 웹 링크를 확인할 수 있습니다.',
          ),
          const SizedBox(height: 24),

          // 카테고리 필터 칩
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final filter in ProjectFilter.values)
                _FilterChipButton(
                  key: ValueKey('project-filter-${filter.name}'),
                  label: filter.label,
                  count: allProjects.where((p) => filter.matches(p)).length,
                  isSelected: _selectedFilter == filter,
                  onTap: () => setState(() => _selectedFilter = filter),
                ),
            ],
          ),
          const SizedBox(height: 28),

          // 반응형 카드 그리드 (Wrap + 계산된 너비로 오버플로우 방지)
          LayoutBuilder(
            builder: (context, constraints) {
              const spacing = 24.0;
              final int columns;
              if (constraints.maxWidth >= 1020) {
                columns = 3;
              } else if (constraints.maxWidth >= 660) {
                columns = 2;
              } else {
                columns = 1;
              }
              final cardWidth =
                  (constraints.maxWidth - spacing * (columns - 1)) / columns;

              return Wrap(
                spacing: spacing,
                runSpacing: spacing,
                children: [
                  for (final project in filtered)
                    SizedBox(
                      width: cardWidth,
                      child: ProjectCard(
                        key: ValueKey('project-card-${project.id}'),
                        project: project,
                        onTap: () => ProjectDetailModal.show(context, project),
                      ),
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

class _FilterChipButton extends StatelessWidget {
  const _FilterChipButton({
    super.key,
    required this.label,
    required this.count,
    required this.isSelected,
    required this.onTap,
  });

  final String label;
  final int count;
  final bool isSelected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      child: GestureDetector(
        onTap: onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 180),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
          decoration: BoxDecoration(
            color: isSelected ? colors.accent : colors.surface,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(
              color: isSelected ? colors.accent : colors.border,
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 13.5,
                  fontWeight: FontWeight.w700,
                  color: isSelected ? Colors.white : colors.textPrimary,
                ),
              ),
              const SizedBox(width: 6),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
                decoration: BoxDecoration(
                  color: isSelected
                      ? Colors.white.withValues(alpha: 0.22)
                      : colors.surfaceElevated,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Text(
                  '$count',
                  style: TextStyle(
                    fontSize: 11.5,
                    fontWeight: FontWeight.w700,
                    color: isSelected ? Colors.white : colors.textSecondary,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
