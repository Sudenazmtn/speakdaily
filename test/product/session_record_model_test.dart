import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:speakdaily/product/models/session_record_model.dart';

void main() {
  test('reads a completed Firestore session', () {
    final completedAt = DateTime(2026, 12, 30, 21, 15);
    final record = SessionRecordModel.fromJson({
      'id': 'abc',
      'scenarioId': 'cafe',
      'level': 'A2',
      'status': 'completed',
      'turnCount': 6,
      'durationSeconds': 290,
      'createdAt': Timestamp.fromDate(completedAt),
      'completedAt': Timestamp.fromDate(completedAt),
      'feedback': {
        'summary': 'ok',
        'practiceTips': ['tip'],
      },
    });

    expect(record.scenario?.id, 'cafe');
    expect(record.completedAt, completedAt);
    expect(record.turnCount, 6);
    expect(record.minutes, 5);
    expect(record.feedback?.practiceTips, ['tip']);
  });

  test('tolerates missing optional fields and a removed scenario', () {
    final record = SessionRecordModel.fromJson({
      'id': 'abc',
      'scenarioId': 'removed',
    });

    expect(record.scenario, isNull);
    expect(record.feedback, isNull);
    expect(record.completedAt, isNull);
    expect(record.minutes, 1);
  });
}
