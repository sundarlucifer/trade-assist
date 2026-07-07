import 'package:flutter/material.dart';

class StockSelector extends StatelessWidget {
  const StockSelector({super.key});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: () {}, // TODO: Show stock selection modal
      child: Row(
        children: [
          Container(
            width: 30,
            height: 30,
            decoration: BoxDecoration(
              color: colors.primary.withValues(alpha: 0.10),
              border: .all(
                color: colors.primary.withValues(alpha: 0.25),
                width: 1,
              ),
              borderRadius: .circular(10),
            ),
            child: Icon(Icons.trending_up, size: 14, color: colors.primary),
          ),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: .start,
            mainAxisSize: .min,
            children: [
              Row(
                mainAxisSize: .min,
                children: [
                  Text(
                    'APPL', // TODO: Read from state
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: .bold,
                      letterSpacing: -0.38,
                      height: 1,
                    ),
                  ),
                  const SizedBox(width: 4),
                  Padding(
                    padding: .only(top: 1),
                    child: Icon(
                      Icons.keyboard_arrow_down,
                      size: 13,
                      color: colors.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 2),
              Text(
                'Stock Name', // TODO: Read from state
                style: TextStyle(
                  fontSize: 10,
                  height: 1,
                  color: colors.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

