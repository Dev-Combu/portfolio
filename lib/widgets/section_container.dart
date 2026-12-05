import 'package:flutter/material.dart';

/// 모든 섹션의 최대 폭(1160px)과 반응형 좌우 여백을 통일하는 컨테이너입니다.
class SectionContainer extends StatelessWidget {
  const SectionContainer({
    super.key,
    required this.child,
    this.padding = EdgeInsets.zero,
    this.maxWidth = 1160,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double maxWidth;

  static double horizontalPaddingForWidth(double width) {
    if (width < 768) return 20;
    if (width < 1100) return 36;
    return 48;
  }

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.sizeOf(context).width;
    final hPad = horizontalPaddingForWidth(screenWidth);

    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth + hPad * 2),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: hPad).add(padding),
          child: child,
        ),
      ),
    );
  }
}
