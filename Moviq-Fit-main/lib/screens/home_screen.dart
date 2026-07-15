import 'package:flutter/material.dart';
import '../data/gym_data.dart';
import '../main.dart';
import '../widgets/barbell_selector.dart';
import '../widgets/equipment_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedKey = 'chest';

  @override
  Widget build(BuildContext context) {
    final group = kMuscleGroups.firstWhere((g) => g.key == _selectedKey);

    return Scaffold(
      backgroundColor: AppColors.bg0,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 24, 20, 40),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Text(
                'GYM EQUIPMENT GUIDE',
                style: TextStyle(
                  color: AppColors.plate,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 2,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'moviQ',
                style: TextStyle(
                  color: AppColors.chalk,
                  fontSize: 40,
                  fontWeight: FontWeight.w900,
                  letterSpacing: -0.5,
                  height: 1.0,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                'Pick a muscle group. See exactly which machines and '
                'equipment to look for on the gym floor, and what each '
                'one does.',
                style: TextStyle(
                  color: AppColors.chalkDim,
                  fontSize: 15,
                  height: 1.5,
                ),
              ),

              const SizedBox(height: 24),

              // Barbell tab selector
              BarbellSelector(
                groups: kMuscleGroups,
                selectedKey: _selectedKey,
                onSelect: (key) => setState(() => _selectedKey = key),
              ),

              const SizedBox(height: 20),

              // Equipment grid — responsive columns based on width
              LayoutBuilder(
                builder: (context, constraints) {
                  final width = constraints.maxWidth;
                  final columns = width > 700
                      ? 3
                      : width > 460
                          ? 2
                          : 1;
                  // Fixed card height per column count — more reliable than
                  // an aspect ratio since tip text length varies, and a
                  // ratio-based height was overflowing on narrower cards.
                  final cardHeight = columns == 1 ? 210.0 : 250.0;
                  return GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: group.items.length,
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: columns,
                      mainAxisSpacing: 14,
                      crossAxisSpacing: 14,
                      mainAxisExtent: cardHeight,
                    ),
                    itemBuilder: (context, index) {
                      return EquipmentCard(item: group.items[index]);
                    },
                  );
                },
              ),

              const SizedBox(height: 32),

              // Footer
              Container(
                padding: const EdgeInsets.only(top: 20),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: AppColors.line)),
                ),
                child: Text(
                  'Tap between muscle groups above — new equipment loads '
                  'instantly, no scrolling required.',
                  style: TextStyle(
                    color: AppColors.chalkDim,
                    fontSize: 12.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
