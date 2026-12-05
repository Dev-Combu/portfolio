import 'package:flutter/material.dart';
import 'package:pf/models/project.dart';

/// ============================================================================
/// 포트폴리오 콘텐츠 중앙 관리 파일
/// ----------------------------------------------------------------------------
/// - 자기소개, 연락처, 이력서 URL, 기술 스택, 타임라인, 프로젝트 목록을 이 파일에서
///   한 번에 수정·추가할 수 있습니다.
/// - 값이 비어 있거나 null인 선택 항목(예: resumeUrl, period, role, highlights,
///   thumbnailAsset)은 화면에 어색한 빈 공간 없이 자동으로 숨겨집니다.
/// ============================================================================

class PortfolioProfile {
  const PortfolioProfile({
    required this.name,
    required this.brandName,
    required this.badgeText,
    required this.headlineLead,
    required this.headlineAccent,
    required this.bio,
    required this.aboutSummary,
    required this.email,
    required this.githubUrl,
    required this.githubHandle,
    required this.blogUrl,
    required this.blogHandle,
    this.resumeUrl,
  });

  final String name;
  final String brandName;
  final String badgeText;
  final String headlineLead;
  final String headlineAccent;
  final String bio;
  final String aboutSummary;
  final String email;
  final String githubUrl;
  final String githubHandle;
  final String blogUrl;
  final String blogHandle;
  final String? resumeUrl;
}

class SkillItem {
  const SkillItem(this.name, {this.isCore = false});

  final String name;
  final bool isCore;
}

class SkillGroup {
  const SkillGroup({
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.items,
  });

  final String title;
  final String subtitle;
  final IconData icon;
  final List<SkillItem> items;
}

class TimelineEntry {
  const TimelineEntry({
    required this.period,
    required this.title,
    required this.description,
  });

  final String period;
  final String title;
  final String description;
}

class PortfolioData {
  PortfolioData._();

  static const PortfolioProfile profile = PortfolioProfile(
    name: '차부곤',
    brandName: 'DEV.COMBU',
    badgeText: 'Flutter · Mobile & Web Developer',
    headlineLead: '모바일과 웹을 잇는\n개발자,',
    headlineAccent: '차부곤',
    bio: '사용자 경험을 최우선으로 생각하며, 실제 작동하는 서비스를 만드는 데 집중합니다. '
        'Flutter를 주력으로 모바일 앱부터 이 웹 포트폴리오까지 크로스플랫폼 경험을 넓혀가고 있습니다.',
    aboutSummary: '단순히 화면을 구현하는 데 그치지 않고 사용자가 편하게 쓸 수 있는 흐름을 고민합니다. '
        '새로운 기술을 빠르게 학습해 실제 서비스에 적용하고, 팀과의 협업을 통해 완성도를 높이는 과정을 즐깁니다.',
    email: 'qnrhs0913@gmail.com',
    githubUrl: 'https://github.com/Dev-Combu',
    githubHandle: 'github.com/Dev-Combu',
    blogUrl: 'https://mobile-dev.tistory.com',
    blogHandle: 'mobile-dev.tistory.com',
    // 이력서 PDF/노션 링크가 준비되면 아래 주석을 해제하고 URL을 넣으세요.
    // resumeUrl: 'https://...',
  );

  static const List<SkillGroup> skillGroups = [
    SkillGroup(
      title: 'Mobile & Frontend',
      subtitle: '크로스플랫폼 앱과 반응형 웹 UI 구현',
      icon: Icons.devices_rounded,
      items: [
        SkillItem('Flutter', isCore: true),
        SkillItem('Dart', isCore: true),
        SkillItem('React Native'),
        SkillItem('React'),
        SkillItem('Next.js'),
        SkillItem('TypeScript'),
        SkillItem('Swift'),
      ],
    ),
    SkillGroup(
      title: 'Backend & BaaS',
      subtitle: '인증·실시간 데이터·서버리스 연동',
      icon: Icons.cloud_done_outlined,
      items: [
        SkillItem('Firebase', isCore: true),
        SkillItem('Supabase', isCore: true),
      ],
    ),
    SkillGroup(
      title: 'Database',
      subtitle: '관계형 및 NoSQL·캐시 데이터 모델링',
      icon: Icons.storage_rounded,
      items: [
        SkillItem('PostgreSQL'),
        SkillItem('MySQL'),
        SkillItem('MongoDB'),
        SkillItem('Redis'),
      ],
    ),
    SkillGroup(
      title: 'DevOps & Tools',
      subtitle: '자동화 배포 및 협업 디자인 워크플로우',
      icon: Icons.build_circle_outlined,
      items: [
        SkillItem('GitHub Actions', isCore: true),
        SkillItem('GitHub Pages'),
        SkillItem('Figma'),
      ],
    ),
  ];

  static const List<TimelineEntry> timeline = [
    TimelineEntry(
      period: '2026',
      title: 'React Native & Flutter',
      description: 'Flutter Web 포트폴리오 구축 및 크로스플랫폼 사이드 프로젝트 개발',
    ),
    TimelineEntry(
      period: '2025',
      title: 'Flutter',
      description: 'AI 연동 앱 및 Flutter 기반 사이드 프로젝트 설계·구현',
    ),
    TimelineEntry(
      period: '2024',
      title: 'Flutter · React',
      description: 'Flutter·React 기반 웹/앱 개발 및 실서비스 배포 경험',
    ),
    TimelineEntry(
      period: '2019 - 2024',
      title: '인덕대학교',
      description: '알고리즘·자료구조 학습 및 첫 번째 웹 서비스 런칭',
    ),
  ];

  /// 실제 프로젝트 목록입니다.
  /// 스크린샷(thumbnailAsset), 기간(period), 역할(role), 주요 성과(highlights)를
  /// 추가하면 카드와 상세 모달에 자동으로 반영됩니다.
  static const List<Project> projects = [
    Project(
      id: 'rutina',
      title: 'RUTINA',
      tagline: '일상 루틴 관리 애플리케이션',
      description: '루틴을 관리하기 위한 앱입니다. React Native와 Expo 기반으로 프론트엔드를 구현하고, 백엔드 API 및 클라우드 환경과 연동했습니다.',
      platform: ProjectPlatform.reactNative,
      frontendStack: ['React Native', 'Expo'],
      backendStack: ['Java', 'Spring Boot', 'Supabase', 'AWS'],
      githubUrl: 'https://github.com/orgs/Induk-Capstone-team/repositories',
      liveUrl: 'https://rutina.co.kr',
      brandGradient: [Color(0xFF0EA5E9), Color(0xFF6366F1)],
      coverIcon: Icons.task_alt_rounded,
    ),
    Project(
      id: 'do-dream-youth',
      title: 'Do_dream_youth',
      tagline: '성당 학생 출석 관리 애플리케이션',
      description: 'Flutter를 이용한 성당 학생 출석 관리 애플리케이션입니다. Firebase 연동과 GitHub Pages 웹 호스팅으로 실사용 환경을 구성했습니다.',
      platform: ProjectPlatform.flutter,
      frontendStack: ['Flutter', 'Dart'],
      backendStack: ['Firebase', 'GitHub Pages'],
      githubUrl: 'https://github.com/Dev-Combu/Do_dream_youth',
      liveUrl: 'https://dev-combu.github.io/DoDream.github.io/',
      brandGradient: [Color(0xFF10B981), Color(0xFF0EA5E9)],
      coverIcon: Icons.how_to_reg_rounded,
    ),
    Project(
      id: 'aina',
      title: 'Aina',
      tagline: 'AI 기반 감정·일상 일기 앱',
      description: 'Flutter와 Dart를 사용하여 개발한 AI 활용 일기 앱입니다. Supabase를 백엔드로 연동해 일기 기록과 데이터를 관리합니다.',
      platform: ProjectPlatform.flutter,
      frontendStack: ['Flutter', 'Dart'],
      backendStack: ['Supabase'],
      githubUrl: 'https://github.com/Dev-Combu/Aina',
      brandGradient: [Color(0xFF6366F1), Color(0xFFA855F7)],
      coverIcon: Icons.auto_stories_rounded,
    ),
    Project(
      id: 'oz-player',
      title: 'Oz_player',
      tagline: 'AI 맞춤 추천 음악 플레이어',
      description: 'Flutter로 개발한 음악 플레이어 앱입니다. AI를 이용해 사용자의 현재 상태에 맞춘 음악 추천과 직관적인 UI를 제공합니다.',
      platform: ProjectPlatform.flutter,
      frontendStack: ['Flutter', 'Dart', 'Figma'],
      backendStack: ['Firebase'],
      githubUrl: 'https://github.com/Oz-player/oz_player',
      brandGradient: [Color(0xFFEC4899), Color(0xFF8B5CF6)],
      coverIcon: Icons.music_note_rounded,
    ),
    Project(
      id: 'ego',
      title: 'EGO',
      tagline: '일기 작성과 캐릭터 육성 iOS 앱',
      description: 'Swift로 개발한 iOS 앱입니다. 일기를 작성하면서 캐릭터를 성장시키는 인터랙티브 경험을 Firebase 백엔드와 함께 구현했습니다.',
      platform: ProjectPlatform.swift,
      frontendStack: ['Swift', 'Figma'],
      backendStack: ['Firebase'],
      githubUrl: 'https://github.com/EGO-project/EGO',
      brandGradient: [Color(0xFFF97316), Color(0xFFEF4444)],
      coverIcon: Icons.pets_rounded,
    ),
  ];
}
