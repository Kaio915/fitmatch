/// Opções de objetivo usadas no cadastro do aluno e no cálculo de TMB.
///
/// Mantidas num único lugar para garantir que o dropdown do modal "Calcular TMB"
/// use exatamente as mesmas opções do cadastro.
const List<String> kObjectiveOptions = [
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
];

/// Valor legado usado antes de separar "definição" e "hipertrofia".
///
/// Usuários antigos podem ter este texto salvo no campo `objetivos` da API.
const String _legacyDefinitionObjective = 'Definir / Hipertrofia';

/// Normaliza um objetivo vindo da API/banco para um valor válido do dropdown.
///
/// - [null]/vazio/desconhecido -> `null` (dropdown fica sem seleção, sem quebrar);
/// - 'Definir / Hipertrofia' (legado) -> 'Definição muscular';
/// - valores já válidos em [kObjectiveOptions] -> retornados sem alteração.
String? normalizeObjective(String? objective) {
  final value = (objective ?? '').trim();
  if (value.isEmpty) return null;
  if (value == _legacyDefinitionObjective) return 'Definição muscular';
  return kObjectiveOptions.contains(value) ? value : null;
}

/// Ajuste calórico (kcal) a aplicar sobre o Gasto Energético Total (GET).
///
/// - Perder peso: défice de 500 kcal
/// - Definição muscular: défice de 300 kcal
/// - Hipertrofia: superávite de 300 kcal
/// - Ganhar massa muscular / Aumentar força: superávite de 500 kcal
/// - Demais objetivos: manutenção (0 kcal)
int kcalAdjustmentForObjective(String objective) {
  switch (objective.trim()) {
    case 'Perder peso':
      return -500;
    case 'Definição muscular':
    case 'Definir / Hipertrofia':
      return -300;
    case 'Hipertrofia':
      return 300;
    case 'Ganhar massa muscular':
    case 'Aumentar força':
      return 500;
    default:
      return 0;
  }
}
