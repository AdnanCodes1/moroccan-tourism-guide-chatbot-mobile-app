// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatResponse _$ChatResponseFromJson(Map<String, dynamic> json) =>
    _ChatResponse(
      conversationId: json['conversationId'] as String,
      answer: json['answer'] as String,
      sources:
          (json['sources'] as List<dynamic>?)
              ?.map((e) => Source.fromJson(e as Map<String, dynamic>))
              .toList() ??
          const [],
      responseTimeMillis: (json['responseTimeMillis'] as num).toInt(),
    );

Map<String, dynamic> _$ChatResponseToJson(_ChatResponse instance) =>
    <String, dynamic>{
      'conversationId': instance.conversationId,
      'answer': instance.answer,
      'sources': instance.sources,
      'responseTimeMillis': instance.responseTimeMillis,
    };
