import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/widgets/section_container.dart';

/// 상단에 고정되는 글래스모피즘 네비게이션 바입니다.
class PortfolioNavbar extends StatelessWidget {
  const PortfolioNavbar({
    super.key,
    required this.activeSection,
    required this.isScrolled,
    required this.onSelectSection,
    required this.onTapBrand,
    required this.onToggleTheme,
    required this.onOpenDrawer,
  });

  final String activeSection;
  final bool isScrolled;
  final ValueChanged<String> onSelectSection;
  final VoidCallback onTapBrand;
  final VoidCallback onToggleTheme;
  final VoidCallback onOpenDrawer;

  static const List<({String id, String label})> navItems = [
    (id: 'about', label: 'About'),
    (id: 'skills', label: 'Skills'),
    (id: 'projects', label: 'Projects'),
    (id: 'contact', label: 'Contact'),
  ];

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final isMobile = MediaQuery.sizeOf(context).width < 768;

    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          height: 70,
          decoration: BoxDecoration(
            color: colors.background.withValues(alpha: isScrolled ? 0.85 : 0.68),
            border: Border(
              bottom: BorderSide(
                color: isScrolled ? colors.border : Colors.transparent,
                width: 1,
              ),
            ),
          ),
          child: SectionContainer(
            child: Row(
              children: [
                MouseRegion(
                  cursor: SystemMouseCursors.click,
                  child: GestureDetector(
                    onTap: onTapBrand,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            gradient: LinearGradient(
                              colors: [colors.accent, colors.accentSecondary],
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Text(
                          PortfolioData.profile.brandName,
                          style: TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.6,
                            color: colors.textPrimary,
                            fontFamilyFallback: const [
                              'JetBrains Mono',
                              'monospace',
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const Spacer(),
                if (!isMobile) ...[
                  for (final item in navItems)
                    _NavbarLink(
                      label: item.label,
                      isActive: activeSection == item.id,
                      onTap: () => onSelectSection(item.id),
                    ),
                  const SizedBox(width: 12),
                ],
                _ThemeToggleButton(
                  isDark: colors.isDark,
                  onPressed: onToggleTheme,
                ),
                if (isMobile) ...[
                  const SizedBox(width: 8),
                  IconButton(
                    key: const Key('mobile-menu-button'),
                    tooltip: '메뉴 열기',
                    onPressed: onOpenDrawer,
                    icon: Icon(Icons.menu_rounded, color: colors.textPrimary),
                  ),
                ],
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _NavbarLink extends StatefulWidget {
  const _NavbarLink({
    required this.label,
    required this.isActive,
    required this.onTap,
  });

  final String label;
  final bool isActive;
  final VoidCallback onTap;

  @override
  State<_NavbarLink> createState() => _NavbarLinkState();
}

class _NavbarLinkState extends State<_NavbarLink> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final highlighted = widget.isActive || _isHovered;

    return MouseRegion(
      cursor: SystemMouseCursors.click,
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTap: widget.onTap,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          margin: const EdgeInsets.symmetric(horizontal: 4),
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            color: widget.isActive
                ? colors.accent.withValues(alpha: 0.12)
                : (_isHovered
                    ? colors.surfaceElevated.withValues(alpha: 0.7)
                    : Colors.transparent),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            widget.label,
            style: TextStyle(
              fontSize: 14,
              fontWeight: widget.isActive ? FontWeight.w700 : FontWeight.w500,
              color: highlighted ? colors.accent : colors.textSecondary,
            ),
          ),
        ),
      ),
    );
  }
}

class _ThemeToggleButton extends StatelessWidget {
  const _ThemeToggleButton({
    required this.isDark,
    required this.onPressed,
  });

  final bool isDark;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Tooltip(
      message: isDark ? '라이트 모드로 전환' : '다크 모드로 전환',
      child: InkWell(
        key: const Key('theme-toggle-button'),
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12),
        child: Container(
          width: 40,
          height: 40,
          decoration: BoxDecoration(
            color: colors.surface.withValues(alpha: 0.8),
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: colors.border),
          ),
          child: Icon(
            isDark ? Icons.light_mode_rounded : Icons.dark_mode_rounded,
            size: 19,
            color: colors.textPrimary,
          ),
        ),
      ),
    );
  }
}
