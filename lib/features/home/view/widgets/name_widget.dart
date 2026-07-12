import 'package:flutter/material.dart';
import 'package:my_portfolio_flutter/core/expotrs.dart';

class NameWidget extends StatelessWidget {
  const NameWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = context.colors;

    return Row(
      children: [
        const Icon(
          Icons.code,
          size: 24,
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          'Monir',
          style: Theme.of(context).textTheme.headlineLarge?.copyWith(
                fontSize: 24,
                color: colors.textPrimary,
              ),
        ),
        const SizedBox(
          width: 5,
        ),
        Text(
          'Haider Helaee',
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                fontSize: 24,
                color: colors.textSecondary,
              ),
        ),
      ],
    );
  }
}
