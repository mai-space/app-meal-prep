import 'package:flutter_test/flutter_test.dart';
import 'package:mai_meal_prep/hub/hub_mapping.dart';

void main() {
  test('Profil: unbekannte Felder anderer Mai-Apps bleiben erhalten', () {
    final remote = {
      'name': 'Sam',
      'short': 'S',
      'color': '#2A9D8F',
      'kind': 'adult',
      'birth_year': 1990,
      'user_id': 'usr_sam',
      'laundry_color': 'blue', // z. B. aus Mai Household
      'nested': {'a': 1},
    };
    final local = HubMapping.fromRemote('profiles', remote);
    expect(local['name'], 'Sam');
    expect(local.containsKey('laundry_color'), isFalse);
    final back = HubMapping.toRemote('profiles', {
      ...local,
      'eats_with_family': 1,
      'sort_order': 0,
    });
    expect(back['laundry_color'], 'blue');
    expect(back['nested'], {'a': 1});
    expect(back['name'], 'Sam');
    expect(back['user_id'], 'usr_sam');
    expect(back['color'], '#2A9D8F');
  });

  test('Ernährung: bekannte Felder gewinnen vor altem extra', () {
    final local = HubMapping.fromRemote('diets', {
      'allergies': ['peanut'],
      'diet': 'vegan',
      'future_field': true,
    });
    final back = HubMapping.toRemote('diets', {
      ...local,
      'allergies': 'peanut,egg',
    });
    expect(back['allergies'], ['peanut', 'egg']);
    expect(back['diet'], 'vegan');
    expect(back['future_field'], true);
  });
}
