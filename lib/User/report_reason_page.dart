import 'package:flutter/material.dart';
import 'report_details_page.dart';

class ReportReasonPage extends StatelessWidget {
  final String driverName;
  const ReportReasonPage({super.key, required this.driverName});

  @override
  Widget build(BuildContext context) {
    final reasons = [
      "They asked me to pay outside the app",
      "Abusive / offensive behaviour",
      "Discrimination",
      "Not responding to bookings",
      "Something else",
    ];

    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xff5A4634),
        foregroundColor: Colors.white,
        title: Text("Report $driverName"),
        centerTitle: true,
      ),
      body: Column(
        children: [
          const SizedBox(height: 20),

          const CircleAvatar(
            radius: 36,
            backgroundColor: Colors.white,
            child: Icon(Icons.person, size: 40, color: Color(0xff5A4634)),
          ),

          const SizedBox(height: 20),

          const Text(
            "What's happening?",
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
          ),

          const SizedBox(height: 10),

          Expanded(
            child: ListView.builder(
              itemCount: reasons.length,
              itemBuilder: (_, i) {
                return ListTile(
                  title: Text(reasons[i]),
                  trailing: const Icon(Icons.arrow_forward_ios, size: 16),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => ReportDetailsPage(
                          driverName: driverName,
                          reason: reasons[i],
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          )
        ],
      ),
    );
  }
}
