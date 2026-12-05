import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

/// 외부 URL을 새 탭(또는 외부 앱)으로 안전하게 엽니다.
Future<void> openExternalUrl(BuildContext context, String url) async {
  final uri = Uri.tryParse(url);
  if (uri == null || url.trim().isEmpty) {
    _showErrorSnackBar(context, '유효하지 않은 링크입니다.');
    return;
  }

  try {
    final launched = await launchUrl(
      uri,
      mode: LaunchMode.externalApplication,
      webOnlyWindowName: '_blank',
    );
    if (!launched && context.mounted) {
      _showErrorSnackBar(context, '링크를 열 수 없습니다: $url');
    }
  } catch (_) {
    if (context.mounted) {
      _showErrorSnackBar(context, '링크를 여는 중 오류가 발생했습니다: $url');
    }
  }
}

void _showErrorSnackBar(BuildContext context, String message) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));
}
