import 'package:flutter/material.dart';

/// Lightweight, RTL-aware Markdown renderer for chat responses.
///
/// Supports headings (`#`..`###`), bullet lists (`*`, `-`), numbered lists
/// (`1.`), paragraphs, and inline `**bold**`, `*italic*`, and `` `code` ``.
class MarkdownMessageText extends StatelessWidget {
  const MarkdownMessageText(this.data, {super.key, this.style});

  final String data;
  final TextStyle? style;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final baseStyle = style ?? theme.textTheme.bodyMedium ?? const TextStyle();
    final colors = theme.colorScheme;
    final cleaned = _stripCitationMarkers(data);
    final blocks = _parseBlocks(cleaned);

    if (blocks.isEmpty) {
      return SelectableText(cleaned, style: baseStyle);
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < blocks.length; i++) ...[
          if (i > 0) SizedBox(height: blocks[i].topSpacing),
          _buildBlock(blocks[i], baseStyle, theme.textTheme, colors),
        ],
      ],
    );
  }

  Widget _buildBlock(
    _MdBlock block,
    TextStyle baseStyle,
    TextTheme textTheme,
    ColorScheme colors,
  ) {
    switch (block.type) {
      case _MdBlockType.heading:
        final headingStyle = switch (block.level) {
          1 => textTheme.titleLarge ?? baseStyle,
          2 => textTheme.titleMedium ?? baseStyle,
          _ => textTheme.titleSmall ?? baseStyle,
        }.copyWith(fontWeight: FontWeight.w700, color: baseStyle.color);
        return SelectableText.rich(
          TextSpan(children: _parseInline(block.text, headingStyle, colors)),
        );
      case _MdBlockType.bullet:
        final indent = block.level * 12.0;
        return Padding(
          padding: EdgeInsetsDirectional.only(start: indent),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: Text(
                  '•',
                  style: baseStyle.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              Expanded(
                child: SelectableText.rich(
                  TextSpan(
                    children: _parseInline(block.text, baseStyle, colors),
                  ),
                ),
              ),
            ],
          ),
        );
      case _MdBlockType.numbered:
        final indent = block.level * 12.0;
        return Padding(
          padding: EdgeInsetsDirectional.only(start: indent),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Padding(
                padding: const EdgeInsetsDirectional.only(end: 8),
                child: Text(
                  '${block.marker}.',
                  style: baseStyle.copyWith(fontWeight: FontWeight.w600),
                ),
              ),
              Expanded(
                child: SelectableText.rich(
                  TextSpan(
                    children: _parseInline(block.text, baseStyle, colors),
                  ),
                ),
              ),
            ],
          ),
        );
      case _MdBlockType.paragraph:
        return SelectableText.rich(
          TextSpan(children: _parseInline(block.text, baseStyle, colors)),
        );
    }
  }
}

enum _MdBlockType { heading, bullet, numbered, paragraph }

class _MdBlock {
  const _MdBlock({
    required this.type,
    required this.text,
    this.level = 0,
    this.marker = '',
    this.topSpacing = 8,
  });

  final _MdBlockType type;
  final String text;
  final int level;
  final String marker;
  final double topSpacing;
}

final _citationRegex = RegExp(r'[ \t]*\[\d+(?:[ \t]*,[ \t]*\d+)*\]');

String _stripCitationMarkers(String raw) => raw.replaceAll(_citationRegex, '');

final _headingRegex = RegExp(r'^(#{1,3})\s+(.+)$');
final _bulletRegex = RegExp(r'^(\s*)[*\-+]\s+(.+)$');
final _numberedRegex = RegExp(r'^(\s*)(\d+)\.\s+(.+)$');
final _inlineRegex = RegExp(
  r'(\*\*(.+?)\*\*|__(.+?)__|`([^`]+?)`|\*([^*]+?)\*|_([^_]+?)_)',
);

List<_MdBlock> _parseBlocks(String raw) {
  final lines = raw.replaceAll('\r\n', '\n').split('\n');
  final blocks = <_MdBlock>[];
  final paragraphLines = <String>[];
  var sawBlankLine = false;

  void flushParagraph() {
    if (paragraphLines.isEmpty) return;
    blocks.add(
      _MdBlock(
        type: _MdBlockType.paragraph,
        text: paragraphLines.join('\n'),
        topSpacing: 8,
      ),
    );
    paragraphLines.clear();
  }

  for (final line in lines) {
    if (line.trim().isEmpty) {
      flushParagraph();
      sawBlankLine = true;
      continue;
    }

    final headingMatch = _headingRegex.firstMatch(line.trimLeft());
    if (headingMatch != null) {
      flushParagraph();
      blocks.add(
        _MdBlock(
          type: _MdBlockType.heading,
          level: headingMatch.group(1)!.length,
          text: headingMatch.group(2)!.trim(),
          topSpacing: 12,
        ),
      );
      sawBlankLine = false;
      continue;
    }

    final bulletMatch = _bulletRegex.firstMatch(line);
    if (bulletMatch != null) {
      flushParagraph();
      final indentSpaces = bulletMatch.group(1)!.length;
      blocks.add(
        _MdBlock(
          type: _MdBlockType.bullet,
          level: indentSpaces ~/ 2,
          text: bulletMatch.group(2)!.trim(),
          topSpacing: sawBlankLine ? 8 : 4,
        ),
      );
      sawBlankLine = false;
      continue;
    }

    final numberedMatch = _numberedRegex.firstMatch(line);
    if (numberedMatch != null) {
      flushParagraph();
      final indentSpaces = numberedMatch.group(1)!.length;
      blocks.add(
        _MdBlock(
          type: _MdBlockType.numbered,
          level: indentSpaces ~/ 2,
          marker: numberedMatch.group(2)!,
          text: numberedMatch.group(3)!.trim(),
          topSpacing: sawBlankLine ? 8 : 4,
        ),
      );
      sawBlankLine = false;
      continue;
    }

    paragraphLines.add(line);
    sawBlankLine = false;
  }

  flushParagraph();
  return blocks;
}

List<InlineSpan> _parseInline(
  String text,
  TextStyle baseStyle,
  ColorScheme colors,
) {
  final spans = <InlineSpan>[];
  var currentIndex = 0;

  for (final match in _inlineRegex.allMatches(text)) {
    if (match.start > currentIndex) {
      spans.add(
        TextSpan(
          text: text.substring(currentIndex, match.start),
          style: baseStyle,
        ),
      );
    }

    final boldText = match.group(2) ?? match.group(3);
    final codeText = match.group(4);
    final italicText = match.group(5) ?? match.group(6);

    if (boldText != null) {
      spans.add(
        TextSpan(
          text: boldText,
          style: baseStyle.copyWith(fontWeight: FontWeight.w700),
        ),
      );
    } else if (codeText != null) {
      spans.add(
        TextSpan(
          text: codeText,
          style: baseStyle.copyWith(
            fontFamily: 'monospace',
            backgroundColor: colors.surfaceContainerHighest,
          ),
        ),
      );
    } else if (italicText != null) {
      spans.add(
        TextSpan(
          text: italicText,
          style: baseStyle.copyWith(fontStyle: FontStyle.italic),
        ),
      );
    }

    currentIndex = match.end;
  }

  if (currentIndex < text.length) {
    spans.add(TextSpan(text: text.substring(currentIndex), style: baseStyle));
  }

  return spans;
}
