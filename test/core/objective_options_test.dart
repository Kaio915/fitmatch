import 'package:flutter_test/flutter_test.dart';

import 'package:fitmatch/core/objective_options.dart';

void main() {
  test('objective options separate definition and hypertrophy', () {
    expect(
      kObjectiveOptions,
      [
        'Perder peso',
        'Ganhar massa muscular',
        'Definição muscular',
        'Hipertrofia',
        'Aumentar força',
        'Melhorar condicionamento',
        'Melhorar saúde e disposição',
        'Melhorar postura',
        'Reabilitação / Fortalecimento',
        'Preparação para prova (corrida, TAF, etc.)',
      ],
    );
  });

  test('calorie adjustments support current and saved objectives', () {
    expect(kcalAdjustmentForObjective('Perder peso'), -500);
    expect(kcalAdjustmentForObjective('Definição muscular'), -300);
    expect(kcalAdjustmentForObjective('Definir / Hipertrofia'), -300);
    expect(kcalAdjustmentForObjective('Hipertrofia'), 300);
    expect(kcalAdjustmentForObjective('Ganhar massa muscular'), 500);
    expect(kcalAdjustmentForObjective('Aumentar força'), 500);
    expect(kcalAdjustmentForObjective('Melhorar postura'), 0);
  });
}
