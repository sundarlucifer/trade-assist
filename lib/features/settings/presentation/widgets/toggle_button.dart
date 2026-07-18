import 'package:flutter/material.dart';

class ToggleButton extends StatelessWidget {
  final bool value;
  final void Function() onChanged;

  const ToggleButton({super.key, required this.value, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return GestureDetector(
      onTap: onChanged,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        width: 44,
        height: 26,
        curve: Curves.decelerate,
        duration: const Duration(milliseconds: 200),
        decoration: BoxDecoration(
          borderRadius: .circular(13),
          color: value ? colors.primary : colors.surfaceContainer,
          border: .all(
            color: value ? Colors.transparent : colors.outlineVariant,
          ),
        ),
        child: AnimatedAlign(
          curve: Curves.easeInOutCubic,
          duration: const Duration(milliseconds: 200),
          alignment: value ? .centerRight : .centerLeft,
          child: Container(
            width: 18,
            height: 18,
            margin: .symmetric(horizontal: 3),
            decoration: BoxDecoration(
              shape: .circle,
              color: value ? colors.onPrimary : colors.onSurfaceVariant,
              boxShadow: [
                if (!value)
                  BoxShadow(
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                    color: Colors.black.withValues(alpha: 0.2),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
