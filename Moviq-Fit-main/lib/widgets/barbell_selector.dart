import 'package:flutter/material.dart';
import '../main.dart';
import '../models/equipment_item.dart';

class BarbellSelector extends StatelessWidget {
  final List<MuscleGroup> groups;
  final String selectedKey;
  final ValueChanged<String> onSelect;

  const BarbellSelector({
    super.key,
    required this.groups,
    required this.selectedKey,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 96,
      child: Row(
        children: [
          // Left sleeve bar — fixed width, not flexible
          Container(
            width: 24,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: AppColors.line,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
          // Scrollable plates — takes all remaining space, so it can never
          // push the Row wider than its parent
          Expanded(
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: groups.map((g) {
                  final selected = g.key == selectedKey;
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 5),
                    child: _PlateButton(
                      label: g.label,
                      sub: g.sub,
                      selected: selected,
                      onTap: () => onSelect(g.key),
                    ),
                  );
                }).toList(),
              ),
            ),
          ),
          // Right sleeve bar — fixed width, not flexible
          Container(
            width: 24,
            height: 6,
            margin: const EdgeInsets.symmetric(horizontal: 6),
            decoration: BoxDecoration(
              color: AppColors.line,
              borderRadius: BorderRadius.circular(3),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlateButton extends StatelessWidget {
  final String label;
  final String sub;
  final bool selected;
  final VoidCallback onTap;

  const _PlateButton({
    required this.label,
    required this.sub,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        width: 88,
        height: 88,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: selected ? AppColors.plate : AppColors.bg2,
          border: Border.all(color: AppColors.bg1, width: 6),
        ),
        child: Container(
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? AppColors.plate : AppColors.line,
              width: 2,
            ),
          ),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  label,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: selected ? AppColors.bg0 : AppColors.chalkDim,
                    fontWeight: FontWeight.w600,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  sub.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: (selected ? AppColors.bg0 : AppColors.chalkDim)
                        .withOpacity(0.75),
                    fontWeight: FontWeight.w400,
                    fontSize: 9,
                    letterSpacing: 0.5,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
