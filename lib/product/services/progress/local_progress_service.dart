import 'package:speakdaily/product/models/progress_model.dart';
import 'package:speakdaily/product/services/progress/progress_service.dart';
import 'package:speakdaily/product/utils/helpers/streak_calculator.dart';

final class LocalProgressService implements ProgressService {
  ProgressModel _stored = const ProgressModel();

  @override
  Future<ProgressModel> getProgress() async =>
      StreakCalculator.asOf(_stored, now: DateTime.now());

  @override
  Future<void> recordPractice(Duration practice) async {
    _stored = StreakCalculator.record(
      _stored,
      now: DateTime.now(),
      practice: practice,
    );
  }
}
