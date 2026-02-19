import 'package:flutter/material.dart';
import 'report_review_page.dart';

class ReportDetailsPage extends StatefulWidget {
  final String driverName;
  final String reason;

  const ReportDetailsPage({
    super.key,
    required this.driverName,
    required this.reason,
  });

  @override
  State<ReportDetailsPage> createState() => _ReportDetailsPageState();
}

class _ReportDetailsPageState extends State<ReportDetailsPage> {
  final TextEditingController _detailsController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xffF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xff5A4634),
        foregroundColor: Colors.white,
        title: const Text("More Details"),
      ),
      body: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Text(
              "Reason: ${widget.reason}",
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 20),
            TextField(
              controller: _detailsController,
              maxLines: 5,
              decoration: InputDecoration(
                hintText: "Provide more details (optional)",
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
            const Spacer(),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xffD4A44C),
                  padding: const EdgeInsets.symmetric(vertical: 14),
                ),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => ReportReviewPage(
                        driverName: widget.driverName,
                        reason: widget.reason,
                        details: _detailsController.text,
                      ),
                    ),
                  );
                },
                child: const Text(
                  "Next",
                  style: TextStyle(
                    color: Colors.white, // <-- make text white
                  ),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
