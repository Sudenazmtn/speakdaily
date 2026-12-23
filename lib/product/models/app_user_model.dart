import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:speakdaily/product/utils/enums/auth_status.dart';

part 'app_user_model.freezed.dart';

@freezed
abstract class AppUserModel with _$AppUserModel {
  const factory({
    required String uid,
    required bool isGuest,
    String? email,
    String? displayName,
  }) = _AppUserModel;

  const new _();

  AuthStatus get status => isGuest ? AuthStatus.guest : AuthStatus.member;

  String? get firstName {
    final name = displayName?.trim();
    if (name == null || name.isEmpty) return null;
    return name.split(' ').first;
  }

  String get contactName => displayName ?? email ?? '';

  String get initial {
    if (isGuest) return '';
    final source = (displayName?.trim().isNotEmpty ?? false)
        ? displayName!.trim()
        : email ?? '';
    return source.isEmpty ? '' : source.substring(0, 1).toUpperCase();
  }
}
