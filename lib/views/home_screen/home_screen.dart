import 'package:flutter/material.dart';
import 'package:nesatest/comman_widgets/swipe_button.dart';
import 'package:nesatest/views/product_listing_screen/product_listing_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue.shade200,
      appBar: AppBar(
        title: const Text(
          'Home Screen',
          style: TextStyle(
            fontSize: 20,
            color: Colors.black87,
          ),
        ),
        backgroundColor: Colors.blue.shade100,
        elevation: 0,
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Padding(
            padding: EdgeInsets.only(left: 16, top: 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Track Your\nSpending\nEffortlessly",
                  style: TextStyle(
                    fontSize: 35,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                ),
                SizedBox(height: 16),
                Text(
                  "Manage Your finances easily using our\nintuitive and user-friendly interface and set\nfinancial goals and monitor your progress with ease.",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.black87,
                  ),
                ),
              ],
            ),
          ),
          const Spacer(),
          Padding(
            padding: const EdgeInsets.only(
              left: 8,
              right: 8,
              bottom: 32,
            ),
            child: CustomSwipeButton(
              text: 'Swipe to Continue',
              icon: Icons.arrow_forward,
              onSwipeComplete: () async {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ProductListingScreen(),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
