import 'package:speakdaily/product/utils/enums/demo_reason.dart';

final class AppRuntime {
  const new live() : demoReason = null;

  const new demo(DemoReason this.demoReason);

  final DemoReason? demoReason;

  bool get isDemo => demoReason != null;
}
