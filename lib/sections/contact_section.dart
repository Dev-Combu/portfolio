import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/core/utils/url_helper.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/widgets/section_container.dart';
import 'package:pf/widgets/section_header.dart';

/// 연락처 정보와 원클릭 이메일 복사·메일 앱 열기를 제공하는 Contact 섹션입니다.
class ContactSection extends StatelessWidget {
  const ContactSection({super.key});

  Future<void> _copyEmail(BuildContext context, String email) async {
    await Clipboard.setData(ClipboardData(text: email));
    if (!context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(
          content: Text('이메일 주소($email)가 클립보드에 복사되었습니다.'),
        ),
      );
  }

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);
    final profile = PortfolioData.profile;
    final width = MediaQuery.sizeOf(context).width;
    final isMobile = width < 820;

    return SectionContainer(
      padding: EdgeInsets.symmetric(vertical: isMobile ? 44 : 64),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            eyebrow: '04 / CONTACT',
            title: '연락하기',
            subtitle: '프로젝트 협업이나 채용 관련 문의는 아래 채널을 통해 편하게 연락 주세요.',
          ),
          const SizedBox(height: 32),
          Container(
            width: double.infinity,
            padding: EdgeInsets.all(isMobile ? 22 : 36),
            decoration: BoxDecoration(
              color: colors.surface,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(color: colors.border),
              boxShadow: [
                BoxShadow(
                  color: colors.accent.withValues(
                    alpha: colors.isDark ? 0.07 : 0.05,
                  ),
                  blurRadius: 32,
                  offset: const Offset(0, 12),
                ),
              ],
            ),
            child: isMobile
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _ContactList(
                        profile: profile,
                        onCopyEmail: () => _copyEmail(context, profile.email),
                      ),
                      Divider(height: 36, color: colors.border),
                      _ContactMessagePanel(
                        email: profile.email,
                        onCopyEmail: () => _copyEmail(context, profile.email),
                      ),
                    ],
                  )
                : Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(
                        flex: 11,
                        child: _ContactList(
                          profile: profile,
                          onCopyEmail: () => _copyEmail(context, profile.email),
                        ),
                      ),
                      Container(
                        width: 1,
                        height: 210,
                        margin: const EdgeInsets.symmetric(horizontal: 36),
                        color: colors.border,
                      ),
                      Expanded(
                        flex: 10,
                        child: _ContactMessagePanel(
                          email: profile.email,
                          onCopyEmail: () => _copyEmail(context, profile.email),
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

class _ContactList extends StatelessWidget {
  const _ContactList({
    required this.profile,
    required this.onCopyEmail,
  });

  final PortfolioProfile profile;
  final VoidCallback onCopyEmail;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _ContactRow(
          icon: Icons.email_outlined,
          label: 'Email',
          value: profile.email,
          onTap: () => openExternalUrl(context, 'mailto:${profile.email}'),
          trailing: Tooltip(
            message: '이메일 복사',
            child: IconButton(
              key: const Key('copy-email-icon-button'),
              onPressed: onCopyEmail,
              icon: const Icon(Icons.content_copy_rounded, size: 18),
            ),
          ),
        ),
        const SizedBox(height: 14),
        _ContactRow(
          icon: Icons.code_rounded,
          label: 'GitHub',
          value: profile.githubHandle,
          onTap: () => openExternalUrl(context, profile.githubUrl),
        ),
        const SizedBox(height: 14),
        _ContactRow(
          icon: Icons.article_outlined,
          label: 'Blog',
          value: profile.blogHandle,
          onTap: () => openExternalUrl(context, profile.blogUrl),
        ),
      ],
    );
  }
}

class _ContactRow extends StatelessWidget {
  const _ContactRow({
    required this.icon,
    required this.label,
    required this.value,
    required this.onTap,
    this.trailing,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          color: colors.surfaceElevated,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: colors.border),
        ),
        child: Row(
          children: [
            Container(
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: colors.accent.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(icon, color: colors.accent, size: 20),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: TextStyle(
                      fontSize: 11.5,
                      fontWeight: FontWeight.w700,
                      color: colors.accent,
                      letterSpacing: 0.6,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    value,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 14.5,
                      fontWeight: FontWeight.w600,
                      color: colors.textPrimary,
                    ),
                  ),
                ],
              ),
            ),
            if (trailing != null)
              trailing!
            else
              Icon(
                Icons.arrow_outward_rounded,
                size: 18,
                color: colors.textMuted,
              ),
          ],
        ),
      ),
    );
  }
}

class _ContactMessagePanel extends StatelessWidget {
  const _ContactMessagePanel({
    required this.email,
    required this.onCopyEmail,
  });

  final String email;
  final VoidCallback onCopyEmail;

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '함께 만들 멋진 프로젝트가 있다면\n언제든 편하게 메일 주세요.',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w700,
            height: 1.45,
            color: colors.textPrimary,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          '메일 클라이언트 연결이 어렵다면 아래 버튼으로 주소를 바로 복사할 수 있습니다.',
          style: TextStyle(
            fontSize: 14,
            height: 1.6,
            color: colors.textSecondary,
          ),
        ),
        const SizedBox(height: 22),
        Wrap(
          spacing: 12,
          runSpacing: 12,
          children: [
            FilledButton.icon(
              onPressed: () => openExternalUrl(context, 'mailto:$email'),
              style: FilledButton.styleFrom(
                backgroundColor: colors.accent,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.send_rounded, size: 18),
              label: const Text(
                '이메일 보내기',
                style: TextStyle(fontWeight: FontWeight.w700),
              ),
            ),
            OutlinedButton.icon(
              onPressed: onCopyEmail,
              style: OutlinedButton.styleFrom(
                foregroundColor: colors.textPrimary,
                side: BorderSide(color: colors.border),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 15,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              icon: const Icon(Icons.copy_rounded, size: 17),
              label: const Text(
                '주소 복사',
                style: TextStyle(fontWeight: FontWeight.w600),
              ),
            ),
          ],
        ),
      ],
    );
  }
}
