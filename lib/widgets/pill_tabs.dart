import 'package:flutter/material.dart';

import '../core/app_colors.dart';

class PillTabs extends StatelessWidget {
  const PillTabs({
    super.key,
    required this.labels,
    required this.selectedIndex,
    required this.onChanged,
    this.semanticLabel,
  });

  final List<String> labels;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final String? semanticLabel;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: semanticLabel,
      container: true,
      child: Container(
        padding: const EdgeInsets.all(4),
        decoration: BoxDecoration(
          color: AppColors.midnightRoyalBlue.withOpacity(0.58),
          borderRadius: BorderRadius.circular(10),
          border: Border.all(color: AppColors.antiqueGold.withOpacity(0.32)),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: List.generate(labels.length, (index) {
            final selected = index == selectedIndex;
            return Padding(
              padding: EdgeInsets.only(left: index == 0 ? 0 : 3),
              child: Semantics(
                button: true,
                selected: selected,
                child: Material(
                  color: selected ? AppColors.antiqueGold : Colors.transparent,
                  borderRadius: BorderRadius.circular(7),
                  child: InkWell(
                    onTap: () => onChanged(index),
                    borderRadius: BorderRadius.circular(7),
                    hoverColor: AppColors.antiqueGold.withOpacity(0.1),
                    child: ConstrainedBox(
                      constraints:
                          const BoxConstraints(minHeight: 38, minWidth: 56),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 13),
                        child: Center(
                          child: Text(
                            labels[index],
                            style: TextStyle(
                              color: selected
                                  ? AppColors.midnightRoyalBlue
                                  : AppColors.warmSand,
                              fontSize: 12.5,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          }),
        ),
      ),
    );
  }
}
