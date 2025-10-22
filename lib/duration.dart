import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:lapangan/order.dart';

class DurationPage extends StatelessWidget {
  final Map<String, String> court;
  const DurationPage({super.key, required this.court});

  @override
  Widget build(BuildContext context) {
    final List<Map<String, dynamic>> durations = [
      {
        "label": "1 Hour",
        "hours": 1,
        "description": "Perfect for training",
        "note": "per session",
      },
      {
        "label": "2 Hours",
        "hours": 2,
        "description": "Best value for groups",
        "note": "per session",
      },
      {
        "label": "3 Hours",
        "hours": 3,
        "description": "Great for tournaments",
        "note": "per session",
      },
    ];

    final basePrice = int.tryParse(
          court["price"]!.replaceAll(RegExp(r'[^0-9]'), ''),
        ) ??
        0;

    String formatRupiah(int amount) {
      return NumberFormat.currency(
        locale: 'id_ID',
        symbol: 'Rp ',
        decimalDigits: 0,
      ).format(amount);
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "${court['name']} - Duration",
          style: const TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(12.0),
        child: ListView.separated(
          itemCount: durations.length,
          separatorBuilder: (context, index) => const SizedBox(height: 16),
          itemBuilder: (context, index) {
            final item = durations[index];
            final int hours = item["hours"] as int;
            final int totalPrice = basePrice * hours;

            return GestureDetector(
              onTap: () {
                final Map<String, String> durationMap = {
                  "label": item["label"].toString(),
                  "hours": hours.toString(),
                  "description": item["description"].toString(),
                  "note": item["note"].toString(),
                };

                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => OrderPage(
                      court: court,
                      duration: durationMap,
                      totalPrice: totalPrice,
                    ),
                  ),
                );
              },
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(color: Colors.grey.shade300, width: 1.2),
                ),
                elevation: 2,
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            item["label"],
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            formatRupiah(totalPrice),
                            style: const TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        "${item["description"]} ${item["note"]}",
                        style: const TextStyle(
                          fontSize: 14,
                          color: Colors.grey,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
