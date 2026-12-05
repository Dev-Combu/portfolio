import 'package:flutter/material.dart';
import 'package:pf/core/theme/app_theme.dart';
import 'package:pf/sections/about_section.dart';
import 'package:pf/sections/contact_section.dart';
import 'package:pf/sections/footer_section.dart';
import 'package:pf/sections/hero_section.dart';
import 'package:pf/sections/projects_section.dart';
import 'package:pf/sections/skills_section.dart';
import 'package:pf/widgets/ambient_background.dart';
import 'package:pf/widgets/mobile_drawer.dart';
import 'package:pf/widgets/portfolio_navbar.dart';

/// 포트폴리오의 모든 섹션과 스크롤 네비게이션을 조율하는 메인 페이지입니다.
class HomePage extends StatefulWidget {
  const HomePage({
    super.key,
    required this.onToggleTheme,
  });

  final VoidCallback onToggleTheme;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  final ScrollController _scrollController = ScrollController();

  final GlobalKey _aboutKey = GlobalKey();
  final GlobalKey _skillsKey = GlobalKey();
  final GlobalKey _projectsKey = GlobalKey();
  final GlobalKey _contactKey = GlobalKey();

  String _activeSection = 'about';
  bool _isScrolled = false;
  bool _showBackToTop = false;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_handleScroll);
  }

  @override
  void dispose() {
    _scrollController
      ..removeListener(_handleScroll)
      ..dispose();
    super.dispose();
  }

  void _handleScroll() {
    if (!_scrollController.hasClients) return;

    final offset = _scrollController.offset;
    final nextIsScrolled = offset > 16;
    final nextShowBackToTop = offset > 420;
    final nextActive = _resolveActiveSection();

    if (nextIsScrolled != _isScrolled ||
        nextShowBackToTop != _showBackToTop ||
        nextActive != _activeSection) {
      setState(() {
        _isScrolled = nextIsScrolled;
        _showBackToTop = nextShowBackToTop;
        _activeSection = nextActive;
      });
    }
  }

  String _resolveActiveSection() {
    const double triggerLine = 180;
    final sections = [
      ('contact', _contactKey),
      ('projects', _projectsKey),
      ('skills', _skillsKey),
      ('about', _aboutKey),
    ];

    for (final (id, key) in sections) {
      final ctx = key.currentContext;
      if (ctx == null) continue;
      final renderObject = ctx.findRenderObject();
      if (renderObject is! RenderBox || !renderObject.attached) continue;
      final top = renderObject.localToGlobal(Offset.zero).dy;
      if (top <= triggerLine) {
        return id;
      }
    }
    return 'about';
  }

  void _scrollToSection(String sectionId) {
    final key = switch (sectionId) {
      'about' => _aboutKey,
      'skills' => _skillsKey,
      'projects' => _projectsKey,
      'contact' => _contactKey,
      _ => null,
    };

    final ctx = key?.currentContext;
    if (ctx == null || !_scrollController.hasClients) return;
    final renderObject = ctx.findRenderObject();
    if (renderObject is! RenderBox || !renderObject.attached) return;

    final dy = renderObject.localToGlobal(Offset.zero).dy;
    final targetOffset = (_scrollController.offset + dy - 76).clamp(
      0.0,
      _scrollController.position.maxScrollExtent,
    );

    _scrollController.animateTo(
      targetOffset,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
    );
  }

  void _scrollToTop() {
    if (!_scrollController.hasClients) return;
    _scrollController.animateTo(
      0,
      duration: const Duration(milliseconds: 520),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final colors = PortfolioColors.of(context);

    return Scaffold(
      key: _scaffoldKey,
      backgroundColor: colors.background,
      endDrawer: MobileDrawer(
        activeSection: _activeSection,
        onSelectSection: _scrollToSection,
      ),
      body: Stack(
        children: [
          const Positioned.fill(child: AmbientBackground()),
          Scrollbar(
            controller: _scrollController,
            child: SingleChildScrollView(
              controller: _scrollController,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  HeroSection(
                    onTapProjects: () => _scrollToSection('projects'),
                    onTapContact: () => _scrollToSection('contact'),
                  ),
                  KeyedSubtree(
                    key: _aboutKey,
                    child: const AboutSection(),
                  ),
                  KeyedSubtree(
                    key: _skillsKey,
                    child: const SkillsSection(),
                  ),
                  KeyedSubtree(
                    key: _projectsKey,
                    child: const ProjectsSection(),
                  ),
                  KeyedSubtree(
                    key: _contactKey,
                    child: const ContactSection(),
                  ),
                  const FooterSection(),
                ],
              ),
            ),
          ),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: PortfolioNavbar(
              activeSection: _activeSection,
              isScrolled: _isScrolled,
              onSelectSection: _scrollToSection,
              onTapBrand: _scrollToTop,
              onToggleTheme: widget.onToggleTheme,
              onOpenDrawer: () => _scaffoldKey.currentState?.openEndDrawer(),
            ),
          ),
          Positioned(
            right: 24,
            bottom: 24,
            child: AnimatedScale(
              scale: _showBackToTop ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 180),
              child: AnimatedOpacity(
                opacity: _showBackToTop ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 180),
                child: FloatingActionButton.small(
                  tooltip: '맨 위로 이동',
                  backgroundColor: colors.surfaceElevated,
                  foregroundColor: colors.accent,
                  elevation: 3,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14),
                    side: BorderSide(color: colors.border),
                  ),
                  onPressed: _showBackToTop ? _scrollToTop : null,
                  child: const Icon(Icons.keyboard_arrow_up_rounded, size: 22),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
