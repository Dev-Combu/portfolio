import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/core/utils/url_helper.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/widgets/section_container.dart';

/// 포트폴리오 하단 Footer 섹션입니다.
class FooterSection extends StatelessWidget {
  const FooterSection({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final profile = PortfolioData.profile;
    final isMobile = MediaQuery.sizeOf(context).width < 640;

    return Container(
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: colors.border)),
      ),
      child: SectionContainer(
        padding: const EdgeInsets.symmetric(vertical: 28),
        child: isMobile
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '© 2026 ${profile.name} (${profile.brandName})',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Built with Flutter Web · Hosted on GitHub Pages',
                    style: TextStyle(fontSize: 12.5, color: colors.textMuted),
                  ),
                  const SizedBox(height: 14),
                  _FooterLinks(profile: profile),
                ],
              )
            : Row(
                children: [
                  Text(
                    '© 2026 ${profile.name} (${profile.brandName})',
                    style: TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w600,
                      color: colors.textSecondary,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    '·  Built with Flutter Web',
                    style: TextStyle(fontSize: 13, color: colors.textMuted),
                  ),
                  const Spacer(),
                  _FooterLinks(profile: profile),
                ],
              ),
      ),
    );
  }
}

class _FooterLinks extends StatelessWidget {
  const _FooterLinks({required this.profile});

  final PortfolioProfile profile;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        TextButton(
          onPressed: () => openExternalUrl(context, profile.githubUrl),
          style: TextButton.styleFrom(foregroundColor: colors.textSecondary),
          child: const Text('GitHub'),
        ),
        TextButton(
          onPressed: () => openExternalUrl(context, profile.blogUrl),
          style: TextButton.styleFrom(foregroundColor: colors.textSecondary),
          child: const Text('Blog'),
        ),
      ],
    );
  }
}
