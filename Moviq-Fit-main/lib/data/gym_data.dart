import '../models/equipment_item.dart';

const List<MuscleGroup> kMuscleGroups = [
  MuscleGroup(
    key: 'chest',
    label: 'Chest',
    sub: '& Triceps',
    items: [
      EquipmentItem(
        name: 'Flat barbell bench',
        type: EquipmentType.free,
        icon: 'barbellBench',
        tip: 'The core chest builder. Lie flat, press the bar up from your chest.',
      ),
      EquipmentItem(
        name: 'Incline bench + dumbbells',
        type: EquipmentType.free,
        icon: 'inclineBench',
        tip: 'Angled bench targets the upper chest. Adjustable pin sets the incline.',
      ),
      EquipmentItem(
        name: 'Cable crossover tower',
        type: EquipmentType.machine,
        icon: 'cableTower',
        tip: 'Pull both handles down and inward to squeeze the chest at the finish.',
      ),
      EquipmentItem(
        name: 'Pec deck machine',
        type: EquipmentType.machine,
        icon: 'pecDeck',
        tip: 'Seated machine that brings both arms together in front of your chest.',
      ),
      EquipmentItem(
        name: 'Rope pushdown cable',
        type: EquipmentType.machine,
        icon: 'ropePushdown',
        tip: 'Attach the rope to the high pulley and push down to isolate triceps.',
      ),
      EquipmentItem(
        name: 'Parallel dip bars',
        type: EquipmentType.body,
        icon: 'dipBars',
        tip: 'Lower and press bodyweight up — leans forward for chest, upright for triceps.',
      ),
    ],
  ),
  MuscleGroup(
    key: 'back',
    label: 'Back',
    sub: '& Biceps',
    items: [
      EquipmentItem(
        name: 'Lat pulldown machine',
        type: EquipmentType.machine,
        icon: 'latPulldown',
        tip: 'Pull the bar down to your upper chest to build width in your back.',
      ),
      EquipmentItem(
        name: 'Seated cable row',
        type: EquipmentType.machine,
        icon: 'seatedRow',
        tip: 'Sit and pull the handle to your torso, squeezing shoulder blades together.',
      ),
      EquipmentItem(
        name: 'Pull-up bar',
        type: EquipmentType.body,
        icon: 'pullupBar',
        tip: 'Bodyweight pull straight up until your chin clears the bar.',
      ),
      EquipmentItem(
        name: 'T-bar row station',
        type: EquipmentType.machine,
        icon: 'tbarRow',
        tip: 'Straddle the bar and row the loaded end up toward your ribs.',
      ),
      EquipmentItem(
        name: 'EZ curl bar',
        type: EquipmentType.free,
        icon: 'ezBar',
        tip: 'The zigzag shape is easier on the wrists for standing bicep curls.',
      ),
      EquipmentItem(
        name: 'One-arm dumbbell row bench',
        type: EquipmentType.free,
        icon: 'oneArmRow',
        tip: 'Brace on the bench and row a single dumbbell up to your hip.',
      ),
    ],
  ),
  MuscleGroup(
    key: 'arms',
    label: 'Arms',
    sub: 'isolation',
    items: [
      EquipmentItem(
        name: 'Preacher curl bench',
        type: EquipmentType.free,
        icon: 'preacherCurl',
        tip: 'Angled pad locks your upper arm still so only your forearm moves.',
      ),
      EquipmentItem(
        name: 'Cable curl bar',
        type: EquipmentType.machine,
        icon: 'cableCurl',
        tip: 'Low pulley attachment for constant tension through the whole curl.',
      ),
      EquipmentItem(
        name: 'Overhead cable extension',
        type: EquipmentType.machine,
        icon: 'overheadExt',
        tip: 'Rope pulled from behind your head, extending overhead — hits triceps hard.',
      ),
      EquipmentItem(
        name: 'Hammer curl dumbbells',
        type: EquipmentType.free,
        icon: 'hammerCurl',
        tip: 'Neutral grip, palms facing in, builds the forearm and outer bicep.',
      ),
      EquipmentItem(
        name: 'Rope pushdown cable',
        type: EquipmentType.machine,
        icon: 'ropePushdown',
        tip: 'Same tower as chest day — push the rope down and apart at the bottom.',
      ),
      EquipmentItem(
        name: 'EZ curl bar',
        type: EquipmentType.free,
        icon: 'ezBar',
        tip: 'Load it up for classic barbell curls with less wrist strain.',
      ),
    ],
  ),
  MuscleGroup(
    key: 'legs',
    label: 'Legs',
    sub: '& Abs',
    items: [
      EquipmentItem(
        name: 'Squat rack',
        type: EquipmentType.free,
        icon: 'squatRack',
        tip: 'Set the hooks to shoulder height, unrack the bar and squat.',
      ),
      EquipmentItem(
        name: 'Leg press machine',
        type: EquipmentType.machine,
        icon: 'legPress',
        tip: 'Seated, angled sled — push the platform away with your feet.',
      ),
      EquipmentItem(
        name: 'Leg extension machine',
        type: EquipmentType.machine,
        icon: 'legExt',
        tip: 'Seated, pad rests on your shins — kick forward to isolate quads.',
      ),
      EquipmentItem(
        name: 'Leg curl machine',
        type: EquipmentType.machine,
        icon: 'legCurl',
        tip: 'Lying or seated, pad behind your ankles — curl your heels toward you.',
      ),
      EquipmentItem(
        name: 'Smith machine',
        type: EquipmentType.machine,
        icon: 'smithMachine',
        tip: 'A barbell fixed on vertical rails — good for guided squats and lunges.',
      ),
      EquipmentItem(
        name: 'Calf raise machine',
        type: EquipmentType.machine,
        icon: 'calfRaise',
        tip: 'Shoulder pads loaded — rise up onto your toes to hit the calves.',
      ),
      EquipmentItem(
        name: 'Cable ab crunch',
        type: EquipmentType.machine,
        icon: 'abCrunch',
        tip: 'Kneel under a high pulley and crunch down against the rope.',
      ),
      EquipmentItem(
        name: 'Hanging leg raise station',
        type: EquipmentType.body,
        icon: 'hangingLeg',
        tip: 'Hang from the arm pads and raise your knees or legs toward your chest.',
      ),
      EquipmentItem(
        name: 'Hyperextension bench',
        type: EquipmentType.machine,
        icon: 'hyperBench',
        tip: 'Hips on the pad, lower your torso then raise it to work the lower back and glutes.',
      ),
    ],
  ),
];
