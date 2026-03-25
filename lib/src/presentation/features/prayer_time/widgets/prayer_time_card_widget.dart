import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../../core/extensions/build_context_x.dart';
import '../../../../domain/entities/prayer_schedule_entity.dart';

class PrayerTimeCardWidget extends StatelessWidget {
  const PrayerTimeCardWidget({
    super.key,
    required this.entry,
    this.compact = false,
  });

  final PrayerTimeEntryEntity entry;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;

    return Container(
      padding: compact ? context.padding.compactCard : context.padding.card,
      decoration: BoxDecoration(
        color: context.color.surface,
        borderRadius: BorderRadius.circular(context.radius.large),
        border: Border.all(color: context.color.border),
        boxShadow: const [
          BoxShadow(
            color: Color(0x140E2F2B),
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: compact ? 42 : 48,
            height: compact ? 42 : 48,
            decoration: BoxDecoration(
              color: entry.tint.withValues(alpha: 0.14),
              borderRadius: BorderRadius.circular(context.radius.medium),
            ),
            child: Icon(entry.icon, color: entry.tint),
          ),
          Gap(compact ? spacing.p12 : spacing.p16),
          Text(
            entry.label,
            style: context.textStyle.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          Gap(spacing.p8),
          Text(
            entry.time,
            style: context.textStyle.headlineSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: context.color.textPrimary,
            ),
          ),
        ],
      ),
    );
  }
}
