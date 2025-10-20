import 'package:flutter/material.dart';
import 'package:lapangan/order.dart';

class Duration extends StatelessWidget {
  const Duration({super.key});

  final List<Map<String, String>> packages = const [
    {
      "duration": "1 Hours",
      "price": "Rp 50,000",
      "description": "Perfect for training",
      "note": "per session"
    },
    {
      "duration": "2 Hours",
      "price": "Rp 100,000",
      "description": "Best value for groups",
      "note": "per session"
    },
    {
      "duration": "3 Hours",
      "price": "Rp 150,000",
      "description": "Great for tournaments",
      "note": "per session"
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Package Duration',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: Padding(
        padding: EdgeInsets.all(12.0),
        child: ListView.separated(
          itemCount: packages.length,
          separatorBuilder: (context, index) => SizedBox(height: 16),
          itemBuilder: (context, index) {
            final package = packages[index];

            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Order()),
                );
              },
              child: Card(
                color: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                  side: BorderSide(
                    color: Colors.grey.shade300,
                    width: 1.2,
                  ),
                ),
                elevation: 2,
                child: Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            package["duration"] ?? "",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          Text(
                            package["price"] ?? "",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Colors.black,
                            ),
                          ),
                        ],
                      ),
                     SizedBox(height: 6),
                      Row(
                        children: [
                          Text(
                            package["description"] ?? "",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                         SizedBox(width: 5),
                          Text(
                            package["note"] ?? "",
                            style: TextStyle(
                              fontSize: 14,
                              color: Colors.grey,
                            ),
                          ),
                        ],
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
