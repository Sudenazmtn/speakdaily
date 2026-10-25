import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/services/auth/auth_service.dart';
import 'package:speakdaily/product/services/progress/progress_service.dart';
import 'package:speakdaily/product/utils/enums/firebase_enum.dart';
import 'package:speakdaily/product/utils/helpers/streak_calculator.dart';

final class FirestoreProgressService implements ProgressService {
  new(this._auth) : _db = FirebaseFirestore.instance;

  final AuthService _auth;
  final FirebaseFirestore _db;

  DocumentReference<Map<String, dynamic>> get _user =>
      _db.collection(Collections.users.name).doc(_auth.requireUserId);

  Future<ProgressModel> _readStored() async {
    final snapshot = await _user.get();
    return ProgressModel.fromJson(snapshot.data() ?? const {});
  }

  @override
  Future<ProgressModel> getProgress() async =>
      StreakCalculator.asOf(await _readStored(), now: DateTime.now());

  @override
  Future<void> recordPractice(Duration practice) async {
    final updated = StreakCalculator.record(
      await _readStored(),
      now: DateTime.now(),
      practice: practice,
    );
    await _user.set({
      FirebaseField.streakDays.name: updated.streakDays,
      FirebaseField.todaySeconds.name: updated.todaySeconds,
      FirebaseField.lastPracticeDay.name: updated.lastPracticeDay,
    }, SetOptions(merge: true));
  }
}
