import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:pf/data/portfolio_data.dart';
import 'package:pf/main.dart';

void main() {
  Future<void> setViewportSize(WidgetTester tester, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  }

  testWidgets('데스크탑 뷰포트에서 전체 섹션이 오버플로우 없이 렌더링되고 이메일이 통일되어 있다', (
    WidgetTester tester,
  ) async {
    await setViewportSize(tester, const Size(1440, 900));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();

    expect(find.text('DEV.COMBU'), findsOneWidget);
    expect(find.textContaining('차부곤'), findsWidgets);
    expect(find.text(PortfolioData.profile.email), findsWidgets);
    expect(find.textContaining('bugoncha@gmail.com'), findsNothing);

    for (final project in PortfolioData.projects) {
      expect(
        find.byKey(ValueKey('project-card-${project.id}')),
        findsOneWidget,
      );
    }
    expect(tester.takeException(), isNull);
  });

  testWidgets('모바일 뷰포트에서 메뉴 버튼으로 Drawer를 열 수 있고 오버플로우가 없다', (
    WidgetTester tester,
  ) async {
    await setViewportSize(tester, const Size(390, 844));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();

    final menuButton = find.byKey(const Key('mobile-menu-button'));
    expect(menuButton, findsOneWidget);

    await tester.tap(menuButton);
    await tester.pumpAndSettle();

    expect(find.byType(Drawer), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('테마 토글 버튼이 MaterialApp의 themeMode를 전환한다', (
    WidgetTester tester,
  ) async {
    await setViewportSize(tester, const Size(1440, 900));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();

    final initialMode = tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode;

    await tester.tap(find.byKey(const Key('theme-toggle-button')));
    await tester.pumpAndSettle();

    final toggledMode = tester.widget<MaterialApp>(find.byType(MaterialApp)).themeMode;
    expect(toggledMode, isNot(equals(initialMode)));
  });

  testWidgets('프로젝트 필터가 카테고리별로 카드를 정확히 필터링한다', (
    WidgetTester tester,
  ) async {
    await setViewportSize(tester, const Size(1440, 900));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();

    // 상단 네비게이션 바의 Projects 클릭으로 프로젝트 섹션으로 이동
    await tester.tap(find.text('Projects').first);
    await tester.pumpAndSettle();

    // Swift 필터 선택 -> EGO만 표시
    final swiftFilter = find.byKey(const ValueKey('project-filter-swift'));
    await tester.tap(swiftFilter);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('project-card-ego')), findsOneWidget);
    expect(find.byKey(const ValueKey('project-card-aina')), findsNothing);

    // Live Web 필터 선택 -> RUTINA, Do_dream_youth만 표시
    final liveFilter = find.byKey(const ValueKey('project-filter-live'));
    await tester.tap(liveFilter);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('project-card-rutina')), findsOneWidget);
    expect(
      find.byKey(const ValueKey('project-card-do-dream-youth')),
      findsOneWidget,
    );
    expect(find.byKey(const ValueKey('project-card-ego')), findsNothing);

    // 전체 필터 복귀 -> 모든 프로젝트 표시
    final allFilter = find.byKey(const ValueKey('project-filter-all'));
    await tester.tap(allFilter);
    await tester.pumpAndSettle();

    expect(find.byKey(const ValueKey('project-card-aina')), findsOneWidget);
    expect(find.byKey(const ValueKey('project-card-ego')), findsOneWidget);
  });

  testWidgets('프로젝트 카드를 클릭하면 상세 모달이 열리고 닫기 버튼으로 닫힌다', (
    WidgetTester tester,
  ) async {
    await setViewportSize(tester, const Size(1440, 900));
    await tester.pumpWidget(const MyPortfolio());
    await tester.pumpAndSettle();

    final cardFinder = find.byKey(const ValueKey('project-card-rutina'));
    await tester.ensureVisible(cardFinder);
    await tester.tap(cardFinder);
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsOneWidget);
    expect(find.text('GitHub 소스코드'), findsOneWidget);
    expect(find.text('라이브 웹 열기'), findsOneWidget);

    await tester.tap(find.byKey(const Key('modal-close-button')));
    await tester.pumpAndSettle();

    expect(find.byType(Dialog), findsNothing);
  });
}
