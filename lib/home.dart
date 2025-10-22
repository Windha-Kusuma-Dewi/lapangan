import 'package:flutter/material.dart';
import 'package:lapangan/duration.dart';
import 'package:lapangan/detail.dart';

class Home extends StatelessWidget {
  const Home({super.key});

  final List<Map<String, String>> packages = const [
    {
      "name": "Futsal Court A",
      "image": "assets/images/2.png",
      "rating": "4.8",
      "type": "Indoor • Air Conditioned",
      "price": "Rp 50,000/hour",
      "description":
          "Lapangan futsal ber-AC dengan permukaan lantai sintetis berkualitas tinggi, cocok untuk permainan cepat dan nyaman.",
      "address": "Jl. Merdeka No. 10, Bandung",
    },
    {
      "name": "Basketball Court B",
      "image": "assets/images/3.png",
      "rating": "4.7",
      "type": "Outdoor • Premium Floor",
      "price": "Rp 75,000/hour",
      "description":
          "Lapangan basket outdoor dengan lantai premium dan fasilitas pencahayaan malam hari.",
      "address": "Jl. Diponegoro No. 45, Bandung",
    },
    {
      "name": "Badminton Court C",
      "image": "assets/images/4.png",
      "rating": "4.9",
      "type": "Indoor • Wooden Floor",
      "price": "Rp 45,000/hour",
      "description":
          "Lapangan badminton dengan lantai kayu dan ventilasi alami yang nyaman.",
      "address": "Jl. Asia Afrika No. 23, Bandung",
    },
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Sports Courts',
          style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18),
        ),
        centerTitle: true,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(20),
        itemCount: packages.length,
        separatorBuilder: (context, index) => SizedBox(height: 20),
        itemBuilder: (context, index) {
          final package = packages[index];
          return InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => DetailPage(court: package),
                ),
              );
            },
            child: Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(15),
                side: BorderSide(color: Colors.grey.shade300, width: 1),
              ),
              elevation: 4,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(15),
                    ),
                    child: Image.asset(
                      package["image"]!,
                      height: 200,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15, vertical: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              package["name"]!,
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                            Row(
                              children: [
                                Icon(Icons.star, color: Colors.amber, size: 16),
                                SizedBox(width: 3),
                                Text(
                                  package["rating"]!,
                                  style: TextStyle(fontSize: 14),
                                ),
                              ],
                            ),
                          ],
                        ),
                        SizedBox(height: 4),
                        Text(
                          package["type"]!,
                          style: TextStyle(
                            color: Colors.grey[600],
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 15),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(
                              package["price"]!,
                              style: TextStyle(
                                fontWeight: FontWeight.w600,
                                fontSize: 17,
                              ),
                            ),
                            ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.black,
                                foregroundColor: Colors.white,
                                minimumSize: const Size(80, 40),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                              onPressed: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) =>
                                        DurationPage(court: package),
                                  ),
                                );
                              },
                              child: const Text("Select"),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
