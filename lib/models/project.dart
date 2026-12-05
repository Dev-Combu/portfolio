import 'package:flutter/material.dart';

/// 프로젝트의 주 플랫폼 분류입니다.
enum ProjectPlatform {
  flutter('Flutter'),
  reactNative('React Native'),
  swift('Swift');

  const ProjectPlatform(this.label);

  final String label;
}

/// 포트폴리오에 표시할 프로젝트 데이터 모델입니다.
class Project {
  const Project({
    required this.id,
    required this.title,
    required this.tagline,
    required this.description,
    required this.platform,
    required this.frontendStack,
    required this.githubUrl,
    required this.brandGradient,
    required this.coverIcon,
    this.backendStack = const [],
    this.liveUrl,
    this.period,
    this.role,
    this.teamInfo,
    this.highlights = const [],
    this.thumbnailAsset,
  });

  final String id;
  final String title;
  final String tagline;
  final String description;
  final ProjectPlatform platform;
  final List<String> frontendStack;
  final List<String> backendStack;
  final String githubUrl;
  final String? liveUrl;
  final String? period;
  final String? role;
  final String? teamInfo;
  final List<String> highlights;
  final String? thumbnailAsset;
  final List<Color> brandGradient;
  final IconData coverIcon;

  /// 실제 라이브 웹 URL이 등록되어 있는지 여부입니다.
  bool get hasLiveUrl => liveUrl != null && liveUrl!.trim().isNotEmpty;

  /// 카드 요약 표시용 전체 기술 스택 목록입니다.
  List<String> get allStacks => [...frontendStack, ...backendStack];
}
