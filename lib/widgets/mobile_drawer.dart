import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/core/utils/url_helper.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/widgets/portfolio_navbar.dart';

/// 모바일 뷰포트용 우측 슬라이드 네비게이션 드로어입니다.
class MobileDrawer extends StatelessWidget {
  const MobileDrawer({
    super.key,
    required this.activeSection,
    required this.onSelectSection,
  });

  final String activeSection;
  final ValueChanged<String> onSelectSection;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final profile = PortfolioData.profile;

    return Drawer(
      backgroundColor: colors.surface,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(left: Radius.circular(24)),
      ),
      child: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    profile.brandName,
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w800,
                      color: colors.textPrimary,
                      fontFamilyFallback: const ['JetBrains Mono', 'monospace'],
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: Icon(Icons.close_rounded, color: colors.textSecondary),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Text(
                profile.badgeText,
                style: TextStyle(fontSize: 12.5, color: colors.textSecondary),
              ),
              Divider(height: 32, color: colors.border),
              for (final item in PortfolioNavbar.navItems)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: ListTile(
                    selected: activeSection == item.id,
                    selectedTileColor: colors.accent.withValues(alpha: 0.12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    title: Text(
                      item.label,
                      style: TextStyle(
                        fontWeight: activeSection == item.id
                            ? FontWeight.w700
                            : FontWeight.w500,
                        color: activeSection == item.id
                            ? colors.accent
                            : colors.textPrimary,
                      ),
                    ),
                    trailing: Icon(
                      Icons.arrow_forward_ios_rounded,
                      size: 14,
                      color: activeSection == item.id
                          ? colors.accent
                          : colors.textMuted,
                    ),
                    onTap: () {
                      Navigator.of(context).pop();
                      onSelectSection(item.id);
                    },
                  ),
                ),
              const Spacer(),
              Divider(height: 24, color: colors.border),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        openExternalUrl(context, profile.githubUrl);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.textPrimary,
                        side: BorderSide(color: colors.border),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.code_rounded, size: 17),
                      label: const Text('GitHub'),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: OutlinedButton.icon(
                      onPressed: () {
                        Navigator.of(context).pop();
                        openExternalUrl(context, profile.blogUrl);
                      },
                      style: OutlinedButton.styleFrom(
                        foregroundColor: colors.textPrimary,
                        side: BorderSide(color: colors.border),
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                      icon: const Icon(Icons.article_outlined, size: 17),
                      label: const Text('Blog'),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
