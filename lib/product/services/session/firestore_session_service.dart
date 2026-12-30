import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:speakdaily/product/models/chat_turn_model.dart';
import 'package:speakdaily/product/models/scenario_model.dart';
import 'package:speakdaily/product/models/session_feedback_model.dart';
import 'package:speakdaily/product/models/session_record_model.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/services/session/session_service.dart';
import 'package:speakdaily/product/utils/constants/app_constants.dart';
import 'package:speakdaily/product/utils/enums/firebase_enum.dart';

final class FirestoreSessionService implements SessionService {
  new(this._auth) : _db = FirebaseFirestore.instance;

  final AuthService _auth;
  final FirebaseFirestore _db;

  CollectionReference<Map<String, dynamic>> get _sessions => _db
      .collection(Collections.users.name)
      .doc(_auth.requireUserId)
      .collection(Collections.sessions.name);

  @override
  String newSessionId() => _sessions.doc().id;

  @override
  Future<void> createSession(String sessionId, ScenarioModel scenario) {
    return _sessions.doc(sessionId).set({
      FirebaseField.scenarioId.name: scenario.id,
      FirebaseField.level.name: scenario.level.label,
      FirebaseField.status.name: SessionStatus.active.name,
      FirebaseField.turnCount.name: 0,
      FirebaseField.createdAt.name: FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<void> addTurn(String sessionId, ChatTurnModel turn) {
    final session = _sessions.doc(sessionId);
    final batch = _db.batch()
      ..set(session.collection(Collections.turns.name).doc(), {
        ...turn.toJson(),
        FirebaseField.createdAt.name: FieldValue.serverTimestamp(),
      });
    if (turn.isUser) {
      batch.update(session, {
        FirebaseField.turnCount.name: FieldValue.increment(1),
      });
    }
    return batch.commit();
  }

  @override
  Future<void> completeSession(
    String sessionId, {
    required SessionFeedbackModel feedback,
    required Duration duration,
  }) {
    return _sessions.doc(sessionId).update({
      FirebaseField.status.name: SessionStatus.completed.name,
      FirebaseField.durationSeconds.name: duration.inSeconds,
      FirebaseField.feedback.name: feedback.toJson(),
      FirebaseField.completedAt.name: FieldValue.serverTimestamp(),
    });
  }

  @override
  Future<List<SessionRecordModel>> getCompletedSessions() async {
    final snapshot = await _sessions
        .orderBy(FirebaseField.completedAt.name, descending: true)
        .limit(AppConstants.maxHistorySessions)
        .get();
    return [
      for (final doc in snapshot.docs)
        SessionRecordModel.fromJson({
          ...doc.data(),
          FirebaseField.id.name: doc.id,
        }),
    ];
  }
}
