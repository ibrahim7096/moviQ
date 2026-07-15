enum EquipmentType { free, machine, body }

class EquipmentItem {
  final String name;
  final EquipmentType type;
  final String icon; // key into kGymIconPaths
  final String tip;

  const EquipmentItem({
    required this.name,
    required this.type,
    required this.icon,
    required this.tip,
  });
}

class MuscleGroup {
  final String key;
  final String label;
  final String sub;
  final List<EquipmentItem> items;

  const MuscleGroup({
    required this.key,
    required this.label,
    required this.sub,
    required this.items,
  });
}

extension EquipmentTypeLabel on EquipmentType {
  String get label {
    switch (this) {
      case EquipmentType.free:
        return 'Free weight';
      case EquipmentType.machine:
        return 'Machine';
      case EquipmentType.body:
        return 'Bodyweight';
    }
  }
}
