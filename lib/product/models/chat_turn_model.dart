import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/utils/converters/firebase_model_helper.dart';
import 'package:speakdaily/product/utils/enums/turn_role.dart';

part 'chat_turn_model.freezed.dart';
part 'chat_turn_model.g.dart';

@freezed
abstract class ChatTurnModel with _$ChatTurnModel {
  const factory({
    required TurnRole role,
    required String text,
    @JsonKey(
      fromJson: FirebaseModelHelper.timestampToDateTime,
      toJson: FirebaseModelHelper.dateTimeToTimestamp,
    )
    DateTime? createdAt,
  }) = _ChatTurnModel;

  const new _();

  factory now(TurnRole role, String text) =>
      ChatTurnModel(role: role, text: text, createdAt: DateTime.now());

  factory fromJson(Map<String, dynamic> json) => _$ChatTurnModelFromJson(json);

  bool get isUser => role.isUser;
}
