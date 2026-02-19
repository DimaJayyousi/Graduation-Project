import 'package:flutter/material.dart';

class ReportSuccessPage extends StatelessWidget {
  const ReportSuccessPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(30),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xffF6E7C1),
              ),
              child: const Icon(Icons.check,
                  size: 60, color: Color(0xffD4A44C)),
            ),

            const SizedBox(height: 20),

            const Text(
              "Report Submitted",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 8),

            const Text("Thank you. Our team will review it soon."),

            const SizedBox(height: 30),

            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xffD4A44C),
              ),
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text("Back to Home",style: TextStyle(
                    color: Colors.white, // <-- make text white
                  ),),
            )
          ],
        ),
      ),
    );
  }
}
