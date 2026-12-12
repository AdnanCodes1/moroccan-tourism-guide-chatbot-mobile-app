import 'package:freezed_annotation/freezed_annotation.dart';

part 'source.freezed.dart';
part 'source.g.dart';

@freezed
abstract class Source with _$Source {
  const factory Source({
    required String documentId,
    required int chunkIndex,
    required String title,
    required String content,
    String? language,
    String? destination,
    String? category,
    String? sourceUrl,
    String? documentType,
    required double score,
    @Default({}) Map<String, dynamic> metadata,
  }) = _Source;

  factory Source.fromJson(Map<String, dynamic> json) => _$SourceFromJson(json);
}
