// Raw SVG inner-path fragments, copied 1:1 from the original web app's
// ICONS object. 'STROKE' is replaced with the actual color at render time
// (see gymIconSvg() below) — same trick the original JS used.
const Map<String, String> kGymIconPaths = {
  'barbellBench':
      '<line x1="4" y1="14" x2="36" y2="14" stroke="STROKE" stroke-width="2.5" stroke-linecap="round"/><rect x="2" y="10" width="5" height="8" rx="1.5" fill="STROKE"/><rect x="33" y="10" width="5" height="8" rx="1.5" fill="STROKE"/><rect x="9" y="22" width="22" height="4" rx="1.5" fill="STROKE" opacity="0.9"/><rect x="12" y="26" width="3" height="9" fill="STROKE"/><rect x="25" y="26" width="3" height="9" fill="STROKE"/>',
  'dumbbell':
      '<line x1="8" y1="20" x2="32" y2="20" stroke="STROKE" stroke-width="3" stroke-linecap="round"/><rect x="3" y="12" width="7" height="16" rx="2" fill="STROKE"/><rect x="30" y="12" width="7" height="16" rx="2" fill="STROKE"/>',
  'cableTower':
      '<rect x="6" y="4" width="5" height="32" rx="1.5" fill="STROKE" opacity="0.85"/><circle cx="8.5" cy="10" r="2.5" fill="STROKE"/><line x1="8.5" y1="12" x2="24" y2="26" stroke="STROKE" stroke-width="2" stroke-linecap="round"/><path d="M20 22 L28 22 L28 30 L20 30 Z" fill="none" stroke="STROKE" stroke-width="2"/>',
  'pecDeck':
      '<rect x="16" y="6" width="8" height="26" rx="2" fill="STROKE" opacity="0.85"/><path d="M16 14 C8 14 6 20 8 26" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/><path d="M24 14 C32 14 34 20 32 26" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/>',
  'ropePushdown':
      '<line x1="20" y1="4" x2="20" y2="18" stroke="STROKE" stroke-width="2.5"/><path d="M20 18 C14 22 14 30 12 35" stroke="STROKE" stroke-width="2" fill="none" stroke-linecap="round"/><path d="M20 18 C26 22 26 30 28 35" stroke="STROKE" stroke-width="2" fill="none" stroke-linecap="round"/><circle cx="12" cy="35" r="1.6" fill="STROKE"/><circle cx="28" cy="35" r="1.6" fill="STROKE"/>',
  'dipBars':
      '<rect x="6" y="8" width="4" height="24" rx="1" fill="STROKE" opacity="0.85"/><rect x="30" y="8" width="4" height="24" rx="1" fill="STROKE" opacity="0.85"/><line x1="8" y1="14" x2="8" y2="14" stroke="STROKE"/><line x1="4" y1="16" x2="14" y2="16" stroke="STROKE" stroke-width="3" stroke-linecap="round"/><line x1="26" y1="16" x2="36" y2="16" stroke="STROKE" stroke-width="3" stroke-linecap="round"/>',
  'inclineBench':
      '<line x1="6" y1="30" x2="34" y2="30" stroke="STROKE" stroke-width="2.5" stroke-linecap="round"/><rect x="10" y="12" width="6" height="18" rx="2" fill="STROKE" transform="rotate(-25 13 21)"/><rect x="6" y="28" width="4" height="8" fill="STROKE"/><rect x="26" y="28" width="4" height="8" fill="STROKE"/>',
  'latPulldown':
      '<rect x="17" y="4" width="6" height="10" rx="1.5" fill="STROKE"/><path d="M6 16 L20 14 L34 16" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/><line x1="6" y1="16" x2="6" y2="24" stroke="STROKE" stroke-width="2" stroke-linecap="round"/><line x1="34" y1="16" x2="34" y2="24" stroke="STROKE" stroke-width="2" stroke-linecap="round"/><rect x="15" y="26" width="10" height="10" rx="1.5" fill="STROKE" opacity="0.85"/>',
  'seatedRow':
      '<rect x="4" y="18" width="10" height="4" rx="1.5" fill="STROKE" opacity="0.85"/><line x1="14" y1="20" x2="26" y2="20" stroke="STROKE" stroke-width="2.5"/><path d="M26 15 L33 20 L26 25" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round" stroke-linejoin="round"/><rect x="8" y="22" width="4" height="10" fill="STROKE"/>',
  'pullupBar':
      '<rect x="4" y="6" width="4" height="10" fill="STROKE" opacity="0.85"/><rect x="32" y="6" width="4" height="10" fill="STROKE" opacity="0.85"/><line x1="6" y1="8" x2="34" y2="8" stroke="STROKE" stroke-width="3" stroke-linecap="round"/><path d="M14 8 C13 16 10 20 10 26" stroke="STROKE" stroke-width="2" fill="none" stroke-linecap="round"/><path d="M26 8 C27 16 30 20 30 26" stroke="STROKE" stroke-width="2" fill="none" stroke-linecap="round"/>',
  'ezBar':
      '<path d="M6 20 Q10 14 14 20 T22 20 T30 20" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/><rect x="2" y="17" width="5" height="6" rx="1.5" fill="STROKE"/><rect x="31" y="17" width="5" height="6" rx="1.5" fill="STROKE"/>',
  'tbarRow':
      '<line x1="8" y1="8" x2="8" y2="34" stroke="STROKE" stroke-width="2.5" stroke-linecap="round"/><rect x="4" y="6" width="8" height="4" rx="1" fill="STROKE"/><rect x="12" y="22" width="18" height="4" rx="1.5" fill="STROKE" opacity="0.85" transform="rotate(-8 21 24)"/>',
  'oneArmRow':
      '<rect x="10" y="22" width="20" height="6" rx="2" fill="STROKE" opacity="0.85"/><rect x="14" y="28" width="3" height="7" fill="STROKE"/><rect x="23" y="28" width="3" height="7" fill="STROKE"/><rect x="3" y="10" width="7" height="16" rx="2" fill="STROKE"/><rect x="30" y="10" width="7" height="16" rx="2" fill="STROKE"/>',
  'preacherCurl':
      '<path d="M6 30 L18 12 L30 30" stroke="STROKE" stroke-width="3" fill="none" stroke-linecap="round" stroke-linejoin="round"/><rect x="12" y="14" width="12" height="7" rx="2" fill="STROKE" opacity="0.85"/>',
  'cableCurl':
      '<rect x="6" y="4" width="5" height="26" rx="1.5" fill="STROKE" opacity="0.85"/><line x1="8.5" y1="14" x2="22" y2="26" stroke="STROKE" stroke-width="2" stroke-linecap="round"/><path d="M16 24 Q22 30 28 24" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/><rect x="2" y="21" width="5" height="6" rx="1.5" fill="STROKE"/><rect x="29" y="21" width="5" height="6" rx="1.5" fill="STROKE"/>',
  'overheadExt':
      '<rect x="17" y="4" width="6" height="10" rx="1.5" fill="STROKE"/><line x1="20" y1="14" x2="20" y2="22" stroke="STROKE" stroke-width="2"/><path d="M12 24 Q20 34 28 24" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/>',
  'hammerCurl':
      '<rect x="3" y="12" width="7" height="16" rx="2" fill="STROKE"/><rect x="30" y="12" width="7" height="16" rx="2" fill="STROKE"/><line x1="10" y1="20" x2="30" y2="20" stroke="STROKE" stroke-width="3" stroke-linecap="round"/>',
  'squatRack':
      '<rect x="4" y="4" width="4" height="32" fill="STROKE" opacity="0.85"/><rect x="32" y="4" width="4" height="32" fill="STROKE" opacity="0.85"/><line x1="6" y1="16" x2="34" y2="16" stroke="STROKE" stroke-width="3" stroke-linecap="round"/><circle cx="4" cy="16" r="3" fill="STROKE"/><circle cx="36" cy="16" r="3" fill="STROKE"/>',
  'legPress':
      '<rect x="4" y="26" width="26" height="5" rx="2" fill="STROKE" opacity="0.85" transform="rotate(-18 17 28)"/><rect x="24" y="8" width="10" height="16" rx="2" fill="STROKE" opacity="0.7"/><line x1="8" y1="30" x2="8" y2="36" stroke="STROKE" stroke-width="2.5" stroke-linecap="round"/>',
  'legExt':
      '<rect x="6" y="10" width="6" height="18" rx="2" fill="STROKE" opacity="0.85"/><line x1="9" y1="28" x2="24" y2="28" stroke="STROKE" stroke-width="2.5" stroke-linecap="round"/><line x1="24" y1="12" x2="24" y2="28" stroke="STROKE" stroke-width="2.5" stroke-linecap="round"/><rect x="30" y="10" width="5" height="6" rx="1.5" fill="STROKE"/>',
  'legCurl':
      '<rect x="6" y="16" width="24" height="6" rx="2" fill="STROKE" opacity="0.85"/><line x1="30" y1="19" x2="30" y2="30" stroke="STROKE" stroke-width="2.5" stroke-linecap="round"/><rect x="4" y="27" width="5" height="6" rx="1.5" fill="STROKE"/>',
  'smithMachine':
      '<rect x="6" y="4" width="3" height="32" fill="STROKE" opacity="0.6"/><rect x="31" y="4" width="3" height="32" fill="STROKE" opacity="0.6"/><line x1="6" y1="18" x2="34" y2="18" stroke="STROKE" stroke-width="3" stroke-linecap="round"/><rect x="4" y="16" width="4" height="4" fill="STROKE"/><rect x="32" y="16" width="4" height="4" fill="STROKE"/>',
  'calfRaise':
      '<rect x="8" y="6" width="6" height="8" rx="1.5" fill="STROKE"/><rect x="26" y="6" width="6" height="8" rx="1.5" fill="STROKE"/><rect x="6" y="28" width="28" height="4" rx="2" fill="STROKE" opacity="0.85"/><rect x="10" y="32" width="20" height="3" rx="1.5" fill="STROKE" opacity="0.5"/>',
  'abCrunch':
      '<path d="M8 28 Q20 34 32 28" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/><rect x="16" y="8" width="8" height="16" rx="3" fill="STROKE" opacity="0.85"/>',
  'hangingLeg':
      '<line x1="6" y1="4" x2="34" y2="4" stroke="STROKE" stroke-width="3" stroke-linecap="round"/><line x1="12" y1="4" x2="12" y2="16" stroke="STROKE" stroke-width="2" stroke-linecap="round"/><line x1="28" y1="4" x2="28" y2="16" stroke="STROKE" stroke-width="2" stroke-linecap="round"/><path d="M12 16 L18 30 M28 16 L22 30" stroke="STROKE" stroke-width="2" stroke-linecap="round"/>',
  'hyperBench':
      '<path d="M6 20 Q20 30 34 20" stroke="STROKE" stroke-width="2.5" fill="none" stroke-linecap="round"/><rect x="4" y="24" width="6" height="12" fill="STROKE" opacity="0.85"/><rect x="30" y="10" width="6" height="12" fill="STROKE" opacity="0.85"/>',
};

/// Builds a full, renderable SVG string for a given icon key + stroke color.
/// Mirrors the original JS `icon()` helper: wraps the path fragment in an
/// <svg> tag and substitutes the STROKE placeholder with a real hex color.
String gymIconSvg(String iconKey, String hexColor) {
  final paths = kGymIconPaths[iconKey] ?? '';
  final svg =
      '<svg width="40" height="40" viewBox="0 0 40 40" fill="none" xmlns="http://www.w3.org/2000/svg">$paths</svg>';
  return svg.replaceAll('STROKE', hexColor);
}
