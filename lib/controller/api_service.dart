






import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String _base = 'https://api.frankfurter.app';

  static Future<double> fetchRate({
    required String from,
    required String to,
  }) async {
    if (from == to) return 1.0;
    final uri = Uri.parse('$_base/latest?from=$from&to=$to');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final rate = (data['rates'] as Map)[to];
      return (rate as num).toDouble();
    }
    throw Exception('Failed to fetch rate');
  }

  static Future<List<Map<String, dynamic>>> fetch7DayHistory({
    required String from,
    required String to,
  }) async {
    final now = DateTime.now();
    final start = now.subtract(const Duration(days: 6));
    String fmt(DateTime d) =>
        '${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}';

    final uri = Uri.parse('$_base/${fmt(start)}..${fmt(now)}?from=$from&to=$to');
    final res = await http.get(uri);
    if (res.statusCode == 200) {
      final data = jsonDecode(res.body) as Map<String, dynamic>;
      final rates = (data['rates'] as Map<String, dynamic>);
      return rates.entries
          .map((e) => {
                'date': e.key,
                'rate': (e.value as Map<String, dynamic>)[to] ?? 0.0,
              })
          .toList()
        ..sort((a, b) => (a['date'] as String).compareTo(b['date'] as String));
    }
    throw Exception('Failed to fetch history');
  }
}
