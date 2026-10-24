import 'package:speakdaily/product/models/progress_model.dart';

abstract interface class ProgressService {
  Future<ProgressModel> getProgress();

  Future<void> recordPractice(Duration practice);
}
