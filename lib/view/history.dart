

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:fl_chart/fl_chart.dart';
import '../controller/currency_controller.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});

  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(() {
      Provider.of<CurrencyController>(context, listen: false).loadHistory();
    });
  }

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CurrencyController>(context);

    return Scaffold(
      appBar: AppBar(
        title: const Text("📊 History"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: ctrl.historyLoading
          ? const Center(child: CircularProgressIndicator())
          : ctrl.history7.isEmpty
              ? const Center(child: Text("No history available"))
              : Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    children: [
                      // 🔽 Currency selection row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          DropdownButton<String>(
                            value: ctrl.fromCurrency,
                            items: ctrl.currencies
                                .map((c) =>
                                    DropdownMenuItem(value: c, child: Text(c)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                ctrl.setFromCurrency(val);
                                ctrl.loadHistory();
                              }
                            },
                          ),
                          const SizedBox(width: 12),
                          const Icon(Icons.arrow_forward, size: 28),
                          const SizedBox(width: 12),
                          DropdownButton<String>(
                            value: ctrl.toCurrency,
                            items: ctrl.currencies
                                .map((c) =>
                                    DropdownMenuItem(value: c, child: Text(c)))
                                .toList(),
                            onChanged: (val) {
                              if (val != null) {
                                ctrl.setToCurrency(val);
                                ctrl.loadHistory();
                              }
                            },
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // 📊 Chart in Card
                      Expanded(
                        child: Card(
                          elevation: 4,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(16)),
                          child: Padding(
                            padding: const EdgeInsets.all(16.0),
                            child: LineChart(
                              LineChartData(
                                gridData: FlGridData(show: false),
                                borderData: FlBorderData(show: false),
                                titlesData: FlTitlesData(
                                  leftTitles: AxisTitles(
                                    sideTitles: SideTitles(showTitles: true),
                                  ),
                                  bottomTitles: AxisTitles(
                                    sideTitles: SideTitles(
                                      showTitles: true,
                                      getTitlesWidget: (val, _) {
                                        final idx = val.toInt();
                                        if (idx >= 0 &&
                                            idx < ctrl.history7.length) {
                                          return Text(
                                            ctrl.history7[idx]['date']
                                                .toString()
                                                .substring(5),
                                            style:
                                                const TextStyle(fontSize: 10),
                                          );
                                        }
                                        return const Text('');
                                      },
                                    ),
                                  ),
                                ),
                                lineBarsData: [
                                  LineChartBarData(
                                    isCurved: true,
                                    spots: ctrl.history7
                                        .asMap()
                                        .entries
                                        .map((e) => FlSpot(
                                              e.key.toDouble(),
                                              (e.value['rate'] as num)
                                                  .toDouble(),
                                            ))
                                        .toList(),
                                    gradient: const LinearGradient(
                                      colors: [Colors.blue, Colors.purple],
                                    ),
                                    barWidth: 3,
                                    belowBarData: BarAreaData(
                                      show: true,
                                      gradient: LinearGradient(
                                        colors: [
                                          Colors.blue.withOpacity(0.3),
                                          Colors.purple.withOpacity(0.1)
                                        ],
                                        begin: Alignment.topCenter,
                                        end: Alignment.bottomCenter,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 16),

                      // 📌 Stats Row
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          _statCard(
                              "Min",
                              ctrl.history7
                                  .map((e) => e['rate'] as num)
                                  .reduce((a, b) => a < b ? a : b)
                                  .toStringAsFixed(2)),
                          _statCard(
                              "Max",
                              ctrl.history7
                                  .map((e) => e['rate'] as num)
                                  .reduce((a, b) => a > b ? a : b)
                                  .toStringAsFixed(2)),
                          _statCard(
                              "Latest",
                              (ctrl.history7.last['rate'] as num)
                                  .toStringAsFixed(2)),
                        ],
                      )
                    ],
                  ),
                ),
    );
  }

  Widget _statCard(String label, String value) {
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 16),
        child: Column(
          children: [
            Text(label,
                style: const TextStyle(
                    fontWeight: FontWeight.bold, color: Colors.black54)),
            const SizedBox(height: 4),
            Text(value,
                style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: Colors.blue)),
          ],
        ),
      ),
    );
  }
}
