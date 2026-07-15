import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../data/gym_icons.dart';
import '../main.dart';
import '../models/equipment_item.dart';

class EquipmentCard extends StatelessWidget {
  final EquipmentItem item;

  const EquipmentCard({super.key, required this.item});

  @override
  Widget build(BuildContext context) {
    final svgString = gymIconSvg(item.icon, '#D9A431'); // plate color, matches original

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.bg1,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.line),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AppColors.bg2,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Center(
              child: SvgPicture.string(svgString, width: 30, height: 30),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            item.name,
            style: const TextStyle(
              color: AppColors.chalk,
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            item.tip,
            maxLines: 4,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              color: AppColors.chalkDim,
              fontSize: 13,
              height: 1.55,
            ),
          ),
          const SizedBox(height: 12),
          _TypeTag(type: item.type),
        ],
      ),
    );
  }
}

class _TypeTag extends StatelessWidget {
  final EquipmentType type;

  const _TypeTag({required this.type});

  @override
  Widget build(BuildContext context) {
    late final Color bg;
    late final Color fg;

    switch (type) {
      case EquipmentType.free:
        bg = AppColors.rustDim;
        fg = AppColors.rust;
        break;
      case EquipmentType.machine:
        bg = AppColors.plateDim;
        fg = AppColors.plate;
        break;
      case EquipmentType.body:
        bg = AppColors.bodyGreenBg;
        fg = AppColors.bodyGreenFg;
        break;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 9, vertical: 3),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        type.label.toUpperCase(),
        style: TextStyle(
          color: fg,
          fontSize: 10.5,
          fontWeight: FontWeight.w600,
          letterSpacing: 0.5,
        ),
      ),
    );
  }
}
