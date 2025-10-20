import 'package:flutter/material.dart';

class Booking extends StatelessWidget {
  const Booking({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24, vertical: 32),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SizedBox(height: 30),

              Container(
                height: 80,
                width: 80,
                decoration: BoxDecoration(
                  color: Color(0xffF5F5F5),
                  shape: BoxShape.circle,
                ),
                child: Icon(Icons.check, size: 40, color: Colors.black),
              ),

              SizedBox(height: 24),

              Text(
                "Booking Successful",
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),

              SizedBox(height: 6),
              Text(
                "Your court has been reserved successfully",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey[700]),
              ),

              SizedBox(height: 50),

              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(horizontal: 16, vertical: 30),
                decoration: BoxDecoration(
                  color: (Colors.grey[200]),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      "Booking Details",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 20),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Court Name", style: TextStyle(color: Colors.grey[700], fontSize: 15)),
                        Text("Basketball Court A", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Date", style: TextStyle(color: Colors.grey[700], fontSize: 15)),
                        Text("Dec 15", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Duration", style: TextStyle(color: Colors.grey[700], fontSize: 15)),
                        Text("2 hours", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      ],
                    ),
                    SizedBox(height: 15),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Payment Method", style: TextStyle(color: Colors.grey[700], fontSize: 15)),
                        Text("Cash Payment", style: TextStyle(fontSize: 15, fontWeight: FontWeight.w600)),
                      ],
                    ),

                    Divider(height: 40, color: Colors.black54),

                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text("Total Price", style: TextStyle(color: Colors.grey[700], fontSize: 15)),
                        Text(
                          "Rp. 105.000",
                          style: TextStyle(fontWeight: FontWeight.bold, fontSize: 13),
                        ),
                      ],
                    ),
                  ],
                ),
              ),

              SizedBox(height: 40),

              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.download, color: Colors.white),
                label: Text(
                  "Download Receipt",
                  style: TextStyle(color: Colors.white),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.black,
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),

              SizedBox(height: 12),

              ElevatedButton.icon(
                onPressed: () {},
                icon: Icon(Icons.home, color: Colors.black),
                label: Text(
                  "Back to Home",
                  style: TextStyle(color: Colors.black),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color(0xffF5F5F5),
                  minimumSize: Size(double.infinity, 50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
