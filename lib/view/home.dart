


import 'package:currency_converter/controller/currency_controller.dart';
import 'package:currency_converter/view/fav.dart';
import 'package:currency_converter/view/history.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CurrencyController>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(" Currency Converter"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
        elevation: 0,
        actions: [
          IconButton(
            icon: Icon(
              ctrl.isFavorite ? Icons.star : Icons.star_border,
              color: Colors.yellow,
            ),
            onPressed: ctrl.toggleFavorite,
          ),
          // IconButton(
          //   icon: const Icon(Icons.history),
          //   onPressed: () => Navigator.push(
          //     context,
          //     MaterialPageRoute(builder: (_) => const HistoryScreen()),
          //   ),
          // ),
          // IconButton(
          //   icon: const Icon(Icons.star),
          //   onPressed: () => Navigator.push(
          //     context,
          //     MaterialPageRoute(builder: (_) => const FavoritesScreen()),
          //   ),
          // ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            // 🔢 Amount Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: TextField(
                  decoration: const InputDecoration(
                    labelText: "Enter Amount",
                    prefixIcon: Icon(Icons.attach_money),
                    border: OutlineInputBorder(borderSide: BorderSide.none),
                  ),
                  keyboardType: TextInputType.number,
                  onChanged: ctrl.setAmount,
                  controller: TextEditingController(text: ctrl.amountText),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // 🌍 Currency Selection Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 4,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
                child: Row(
                  children: [
                    Expanded(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: ctrl.from,
                        underline: const SizedBox(),
                        items: ctrl.currencies
                            .map((c) => DropdownMenuItem(
                                  value: c,
                                  child: Text('${ctrl.flagByCode[c]} $c'),
                                ))
                            .toList(),
                        onChanged: (val) => ctrl.setFrom(val!),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.swap_horiz, size: 32),
                      onPressed: ctrl.swap,
                    ),
                    Expanded(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: ctrl.to,
                        underline: const SizedBox(),
                        items: ctrl.currencies
                            .map((c) => DropdownMenuItem(
                                  value: c,
                                  child: Text('${ctrl.flagByCode[c]} $c'),
                                ))
                            .toList(),
                        onChanged: (val) => ctrl.setTo(val!),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 30),

            // 🔄 Converted Result Card
            Card(
              shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16)),
              elevation: 5,
              child: Padding(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                child: ctrl.isLoading
                    ? const Center(child: CircularProgressIndicator())
                    : Column(
                        children: [
                          Text(
                            "${ctrl.amountText} ${ctrl.from}",
                            style: const TextStyle(
                                fontSize: 18, fontWeight: FontWeight.bold),
                          ),
                          const SizedBox(height: 12),
                          const Icon(Icons.arrow_downward,
                              color: Colors.green, size: 28),
                          const SizedBox(height: 12),
                          Text(
                            "${ctrl.convertedAmount.toStringAsFixed(2)} ${ctrl.to}",
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
                              color: Colors.blueAccent,
                            ),
                          ),
                        ],
                      ),
              ),
            ),

            const SizedBox(height: 16),

            if (ctrl.error != null)
              Text(
                ctrl.error!,
                style: const TextStyle(color: Colors.red, fontSize: 14),
              ),
          ],
        ),
      ),
    );
  }
}
