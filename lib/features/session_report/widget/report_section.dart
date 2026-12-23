import 'package:flutter/material.dart';
import 'package:speakdaily/features/session_report/widget/report_section_header.dart';

final class ReportSection extends StatelessWidget {
  const new({
    required this.title,
    required this.icon,
    required this.color,
    required this.children,
    super.key,
  });

  final String title;
  final IconData icon;
  final Color color;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    if (children.isEmpty) return const SizedBox.shrink();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ReportSectionHeader(title: title, icon: icon, color: color),
        ...children,
      ],
    );
  }
}
