import 'package:speakdaily/product/utils/constants/app_durations.dart';

enum HomeSection {
  header,
  demoBanner,
  goal,
  quickStart,
  history,
  scenarios;

  Duration get delay => AppDurations.staggerStep * index;

  Duration delayOfItem(int item) =>
      AppDurations.staggerStep * (index + item + 1);
}
