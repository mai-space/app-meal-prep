import 'dart:convert';

import '../data/app_database.dart';

/// Abbildung lokaler Tabellen auf Sammlungen im Mai Hub.
///
/// App-Tabellen werden 1:1 übertragen (Spaltennamen als Schlüssel, Zeiten
/// in ms, Wahrheitswerte als 0/1). Profile und Ernährung folgen dem
/// gemeinsamen Format aus Protokoll § 9, damit alle Mai-Apps sie lesen.
abstract final class HubMapping {
  static const app = 'mealprep';
  static const hubApp = 'hub';

  /// Einstellung: Familienname aus `family/main`.
  static const familyNameKey = 'hub_family_name';

  static String collectionOf(String table) => switch (table) {
    'profiles' => 'profile',
    'diets' => 'diet',
    _ => table,
  };

  static String? tableOf(String spaceApp, String collection) {
    if (spaceApp == hubApp) {
      return switch (collection) {
        'profile' => 'profiles',
        'diet' => 'diets',
        _ => null,
      };
    }
    if (spaceApp == app && AppDatabase.appTableNames.contains(collection)) {
      return collection;
    }
    return null;
  }

  static List<String> _list(Object? v) => switch (v) {
    final List<Object?> l => [for (final e in l) if (e is String) e],
    final String s when s.isNotEmpty =>
      s.split(',').where((e) => e.isNotEmpty).toList(),
    _ => const [],
  };

  static String _hex(int argb) =>
      '#${(argb & 0xFFFFFF).toRadixString(16).padLeft(6, '0').toUpperCase()}';

  static int? _color(Object? v) {
    if (v is int) return v;
    if (v is! String) return null;
    var h = v.replaceFirst('#', '');
    if (h.length == 3) h = h.split('').map((c) => '$c$c').join();
    final n = int.tryParse(h, radix: 16);
    return n == null ? null : 0xFF000000 | n;
  }

  /// Felder, die diese App selbst kennt; alles andere landet in `extra`.
  static const _known = {
    'profiles': {
      'name', 'short', 'color', 'avatar_blob', 'birth_year', 'user_id',
      'managed_by', 'kind', 'eats_with_family', 'sort_order',
    },
    'diets': {'intolerances', 'allergies', 'diet', 'dislikes', 'notes'},
  };

  static Map<String, dynamic> _extra(Object? raw) {
    if (raw is! String || raw.isEmpty) return {};
    try {
      final v = jsonDecode(raw);
      return v is Map ? v.cast<String, dynamic>() : {};
    } catch (_) {
      return {};
    }
  }

  /// Unbekannte Felder (z. B. von Mai Household) als JSON behalten.
  static String _keepUnknown(String table, Map<String, dynamic> d) {
    final known = _known[table]!;
    return jsonEncode({
      for (final e in d.entries)
        if (!known.contains(e.key)) e.key: e.value,
    });
  }

  /// Lokale Zeile (ohne Meta-Spalten) → Inhalt `d`.
  static Map<String, dynamic> toRemote(String table, Map<String, dynamic> row) {
    switch (table) {
      case 'profiles':
        return {
          ..._extra(row['extra']),
          'name': row['name'],
          'short': row['short'],
          'color': _hex(row['color'] as int? ?? 0),
          'avatar_blob': null,
          'birth_year': row['birth_year'],
          'user_id': row['user_id'],
          'managed_by': _list(row['managed_by']),
          'kind': row['kind'] ?? 'adult',
          // App-spezifisch (andere Apps ignorieren es).
          'eats_with_family': (row['eats_with_family'] as int? ?? 1) != 0,
          'sort_order': row['sort_order'] ?? 0,
        };
      case 'diets':
        return {
          ..._extra(row['extra']),
          'intolerances': _list(row['intolerances']),
          'allergies': _list(row['allergies']),
          'diet': row['diet'] ?? 'omnivore',
          'dislikes': (row['dislikes'] as String? ?? '')
              .split('\n')
              .where((e) => e.trim().isNotEmpty)
              .toList(),
          'notes': row['notes'] ?? '',
        };
      default:
        return Map.of(row);
    }
  }

  /// Inhalt `d` → lokale Spalten. Fehlendes bleibt weg (Standardwerte der
  /// Tabelle); Unbekanntes wird beim Schreiben übersprungen.
  static Map<String, Object?> fromRemote(String table, Map<String, dynamic> d) {
    switch (table) {
      case 'profiles':
        return {
          if (d['name'] is String) 'name': d['name'],
          if (d['short'] is String) 'short': d['short'],
          'color': _color(d['color']) ?? 0xFF2A9D8F,
          if (d['birth_year'] is int) 'birth_year': d['birth_year'],
          'user_id': d['user_id'] is String ? d['user_id'] : null,
          'managed_by': _list(d['managed_by']).join(','),
          if (d['kind'] is String) 'kind': d['kind'],
          if (d['eats_with_family'] is bool)
            'eats_with_family': d['eats_with_family'] == true ? 1 : 0,
          if (d['sort_order'] is int) 'sort_order': d['sort_order'],
          'extra': _keepUnknown(table, d),
        };
      case 'diets':
        return {
          'intolerances': _list(d['intolerances']).join(','),
          'allergies': _list(d['allergies']).join(','),
          'diet': d['diet'] is String ? d['diet'] : 'omnivore',
          'dislikes': _list(d['dislikes']).join('\n'),
          'notes': d['notes'] is String ? d['notes'] : '',
          'extra': _keepUnknown(table, d),
        };
      default:
        return {
          for (final e in d.entries)
            e.key: switch (e.value) {
              final bool b => b ? 1 : 0,
              final Object? v => v,
            },
        };
    }
  }
}
