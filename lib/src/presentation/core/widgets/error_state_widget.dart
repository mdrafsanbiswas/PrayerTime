import 'package:flutter/material.dart';
import 'package:gap/gap.dart';

import '../../../core/extensions/build_context_x.dart';

class ErrorStateWidget extends StatelessWidget {
  const ErrorStateWidget({
    super.key,
    required this.title,
    required this.message,
    required this.buttonLabel,
    required this.onPressed,
  });

  final String title;
  final String message;
  final String buttonLabel;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: context.padding.page,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.cloud_off_rounded,
              size: 56,
              color: context.color.secondary,
            ),
            Gap(context.spacing.p16),
            Text(
              title,
              style: context.textStyle.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
              ),
              textAlign: TextAlign.center,
            ),
            Gap(context.spacing.p8),
            Text(
              message,
              textAlign: TextAlign.center,
              style: context.textStyle.bodyMedium?.copyWith(
                color: context.color.textMuted,
              ),
            ),
            Gap(context.spacing.p20),
            FilledButton(onPressed: onPressed, child: Text(buttonLabel)),
          ],
        ),
      ),
    );
  }
}
