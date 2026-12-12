import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mo_tourism_chatbot/core/theme/app_theme.dart';

double _contrastRatio(Color foreground, Color background) {
  final first = foreground.computeLuminance();
  final second = background.computeLuminance();
  final lighter = first > second ? first : second;
  final darker = first > second ? second : first;
  return (lighter + 0.05) / (darker + 0.05);
}

void main() {
  test('light and dark theme foreground colors meet WCAG AA contrast', () {
    for (final theme in [AppTheme.light, AppTheme.dark]) {
      final colors = theme.colorScheme;
      expect(
        _contrastRatio(colors.onPrimary, colors.primary),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(colors.onSecondary, colors.secondary),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(colors.onError, colors.error),
        greaterThanOrEqualTo(4.5),
      );
      expect(
        _contrastRatio(colors.onSurface, colors.surface),
        greaterThanOrEqualTo(4.5),
      );
    }
  });
}
