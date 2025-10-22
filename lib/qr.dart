import 'package:flutter/material.dart';
import 'package:qr_flutter/qr_flutter.dart';
import 'package:lapangan/booking.dart';

class QRISPayment extends StatelessWidget {
  final Map<String, dynamic> bookingData;
  const QRISPayment({super.key, required this.bookingData});

  String formatPrice(int value) {
    return "Rp ${value.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => "${m[1]}.")}";
  }

  @override
  Widget build(BuildContext context) {
    final int total = (bookingData['total'] is int)
        ? bookingData['total'] as int
        : int.tryParse(bookingData['total'].toString()) ?? 0;
    final String courtName = (bookingData['court'] is Map)
        ? (bookingData['court']['name'] ?? 'Court')
        : 'Court';
    final String qrData =
        "PAYMENT|${bookingData['paymentMethod'] ?? ''}|$courtName|$total";

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text(
          "QRIS Payment",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            color: Colors.black,
            fontSize: 18,
          ),
        ),
        centerTitle: true,
        iconTheme: const IconThemeData(color: Colors.black),
        elevation: 0,
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          children: [
            const SizedBox(height: 20),
            Text(
              "Payment Amount",
              style: TextStyle(fontSize: 14, color: Colors.grey[600]),
            ),
            const SizedBox(height: 4),
            Text(
              formatPrice(total),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 10,
                    offset: const Offset(0, 5),
                  ),
                ],
              ),
              child: QrImageView(
                data: qrData,
                version: QrVersions.auto,
                size: 200,
                backgroundColor: Colors.white,
              ),
            ),
            const SizedBox(height: 24),
            const Text(
              "Scan to Pay",
              style: TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 6),
            Text(
              "Open your mobile banking or e-wallet app\nand scan the QR code above to complete your payment",
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: Colors.grey[600]),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text("Payment confirmed!")),
                );
                // navigasi ke booking setelah konfirmasi
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(
                    builder: (context) => Booking(bookingData: bookingData),
                  ),
                );
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.black,
                minimumSize: const Size(double.infinity, 50),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
              child: const Text(
                "I Have Paid",
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.share, color: Colors.grey[600], size: 20),
                const SizedBox(width: 8),
                Text("Share", style: TextStyle(color: Colors.grey[600])),
                const SizedBox(width: 24),
                Icon(Icons.download, color: Colors.grey[600], size: 20),
                const SizedBox(width: 8),
                Text("Save", style: TextStyle(color: Colors.grey[600])),
              ],
            ),
            const SizedBox(height: 16),
          ],
        ),
      ),
    );
  }
}
