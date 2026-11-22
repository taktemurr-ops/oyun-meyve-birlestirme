import 'package:flutter_test/flutter_test.dart';
import 'package:oyun_meyve_birlestirme/oyun_meyve_birlestirme.dart';

import 'package:studio_core/core/level_plan.dart';

void main() {
  test('33 dilde ad ve anlatım', () {
    expect(meyveConfig.title.length, 33);
    expect(meyveConfig.tagline.length, 33);
    for (final s in meyveConfig.tutorial) {
      expect(s.text.length, 33);
    }
  });

  test('bölümler üretilir ve bot tarafından geçilir', () {
    final planner = LevelPlanner(gameId: meyveId, optionalMechanics: meyveRules.optionalMechanics);
    for (final lv in [1, 77, 1500, 33333, 99999]) {
      expect(meyveRules.build(planner.spec(lv)).validation.ok, isTrue, reason: 'bölüm $lv');
    }
  });
}
