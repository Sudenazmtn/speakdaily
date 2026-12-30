import 'package:flutter/material.dart';
import 'package:speakdaily/features/history/widget/history_card.dart';
import 'package:speakdaily/product/components/animation/fade_slide_in.dart';
import 'package:speakdaily/product/models/session_record_model.dart';
import 'package:speakdaily/product/utils/constants/app_paddings.dart';
import 'package:speakdaily/product/utils/constants/app_sizes.dart';

final class HistoryList extends StatelessWidget {
  const new({required this.sessions, super.key});

  final List<SessionRecordModel> sessions;

  @override
  Widget build(BuildContext context) {
    return FadeSlideIn(
      child: ListView.separated(
        padding:
            AppPaddings.horizontalXL +
            AppPaddings.topM +
            AppPaddings.bottomXXXL,
        itemCount: sessions.length,
        separatorBuilder: (_, _) => const SizedBox(height: AppSizes.m),
        itemBuilder: (_, index) => HistoryCard(session: sessions[index]),
      ),
    );
  }
}
