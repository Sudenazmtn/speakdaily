// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'chat_turn_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChatTurnModel _$ChatTurnModelFromJson(Map<String, dynamic> json) =>
    _ChatTurnModel(
      role: $enumDecode(_$TurnRoleEnumMap, json['role']),
      text: json['text'] as String,
      createdAt: FirebaseModelHelper.timestampToDateTime(json['createdAt']),
    );

Map<String, dynamic> _$ChatTurnModelToJson(_ChatTurnModel instance) =>
    <String, dynamic>{
      'role': _$TurnRoleEnumMap[instance.role]!,
      'text': instance.text,
      'createdAt': FirebaseModelHelper.dateTimeToTimestamp(instance.createdAt),
    };

const _$TurnRoleEnumMap = {
  TurnRole.user: 'user',
  TurnRole.assistant: 'assistant',
};
