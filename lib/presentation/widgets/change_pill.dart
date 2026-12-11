import 'package:crypto/core/helper/formatters.dart';
import 'package:crypto/core/theme/app_theme.dart';
import 'package:flutter/material.dart';

/// Small rounded "▲ 2.76%" badge used across screens.
class ChangePill extends StatelessWidget {
  const ChangePill(this.pct, {super.key, this.fontSize = 11});
  final double pct;
  final double fontSize;

  @override
  Widget build(BuildContext context) {
    final c = AppStyle.change(pct);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
      decoration: BoxDecoration(
        color: c.withValues(alpha: 0.14),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Row(mainAxisSize: MainAxisSize.min, children: [
        Icon(pct >= 0 ? Icons.arrow_drop_up : Icons.arrow_drop_down, size: 16, color: c),
        Text(Formatters.percent(pct), style: AppStyle.text(fontSize, w: FontWeight.w600, color: c)),
        const SizedBox(width: 2),
      ]),
    );
  }
}