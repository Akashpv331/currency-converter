

import 'package:currency_converter/controller/currency_controller.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final ctrl = Provider.of<CurrencyController>(context);

    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text("⭐ Favorites"),
        centerTitle: true,
        backgroundColor: Colors.blueAccent,
      ),
      body: ctrl.favorites.isEmpty
          ? const Center(
              child: Text(
                "No favorites yet",
                style: TextStyle(fontSize: 16, color: Colors.black54),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: ctrl.favorites.length,
              itemBuilder: (_, i) {
                final pair = ctrl.favorites[i];
                final parts = pair.split("->");

                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 8),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16),
                  ),
                  elevation: 4,
                  child: ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                        vertical: 12, horizontal: 16),
                    leading: CircleAvatar(
                      backgroundColor: Colors.blueAccent.withOpacity(0.1),
                      child: const Icon(Icons.monetization_on,
                          color: Colors.blueAccent),
                    ),
                    title: Text(
                      "${parts[0]} → ${parts[1]}",
                      style: const TextStyle(
                          fontSize: 18, fontWeight: FontWeight.w600),
                    ),
                    trailing: const Icon(Icons.arrow_forward_ios,
                        size: 18, color: Colors.grey),
                    onTap: () {
                      ctrl.setFrom(parts[0]);
                      ctrl.setTo(parts[1]);
                      Navigator.pop(context);
                    },
                  ),
                );
              },
            ),
    );
  }
}
