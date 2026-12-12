// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Source _$SourceFromJson(Map<String, dynamic> json) => _Source(
  documentId: json['documentId'] as String,
  chunkIndex: (json['chunkIndex'] as num).toInt(),
  title: json['title'] as String,
  content: json['content'] as String,
  language: json['language'] as String?,
  destination: json['destination'] as String?,
  category: json['category'] as String?,
  sourceUrl: json['sourceUrl'] as String?,
  documentType: json['documentType'] as String?,
  score: (json['score'] as num).toDouble(),
  metadata: json['metadata'] as Map<String, dynamic>? ?? const {},
);

Map<String, dynamic> _$SourceToJson(_Source instance) => <String, dynamic>{
  'documentId': instance.documentId,
  'chunkIndex': instance.chunkIndex,
  'title': instance.title,
  'content': instance.content,
  'language': instance.language,
  'destination': instance.destination,
  'category': instance.category,
  'sourceUrl': instance.sourceUrl,
  'documentType': instance.documentType,
  'score': instance.score,
  'metadata': instance.metadata,
};
