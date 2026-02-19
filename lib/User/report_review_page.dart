import 'package:flutter/material.dart';
import 'report_success_page.dart';

class ReportReviewPage extends StatelessWidget {
  final String driverName;
  final String reason;
  final String details;

  const ReportReviewPage({
    super.key,
    required this.driverName,
    required this.reason,
    required this.details,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xff5A4634),
        foregroundColor: Colors.white,
        title: const Text("Review Report"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Driver: $driverName"),
            const SizedBox(height: 10),
            Text("Reason: $reason"),
            const SizedBox(height: 10),
            Text("Details: ${details.isEmpty ? "None" : details}"),

            const Spacer(),

            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD4A44C),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const ReportSuccessPage(),
                    ),
                  );
                },
                child: const Text("Submit Report",
                style: TextStyle(
                    color: Colors.white, // <-- make text white
                  ),),
              ),
            )
          ],
        ),
      ),
    );
  }
}
