import 'package:flutter/material.dart';


class PayToConfirm extends StatelessWidget {
  const PayToConfirm({super.key});

  Widget detialRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            label,
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
          Text(value),
        ],
      ),
    );
  }

  Widget hospitalCard(String title) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.lightBlue),
      ),
      child: Row(children: [Expanded(child: Text(title))]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.blue,
        title: const Text(
          "Conform Booking",
          style: TextStyle(
            color: Color(
              0xFFFFFFFF,
            ), // Using a white color value (ARGB: 255, 255, 255, 255)
            fontSize: 24,
            fontFamily: 'inter',
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: ListView(
          children: [
            Card(
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 7,
              child: Padding(
                padding: EdgeInsets.all(10),
                child: Column(
                  children: [
                    const Text(
                      "Hospital Information",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 20),
                    detialRow("Hospsital Name", "xxx"),
                    detialRow("Location", "xxx"),
                    detialRow("Mobile Number", "xxx"),
                    detialRow("Doctor Name", "xxx"),
                    detialRow("Appointment date", "xxx"),
                    detialRow("Appointment time", "xxx"),
                    detialRow("consultation fee", "xxx"),

                    const SizedBox(height: 20),
                  ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => Gpay()),
                );
              },
                style: ButtonStyle(
                  backgroundColor: WidgetStateProperty.all<Color>(Colors.blue),
                  foregroundColor: WidgetStateProperty.all<Color>(Colors.white),
                ),
                child: Text(
                  ("Proceed to pay"),
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 18,
                    fontFamily: 'inter',
                  ),
                ),

                    )
                  ],
                ),
              ),
            ),
          ],
        ),
      ),

    );
  }
}
