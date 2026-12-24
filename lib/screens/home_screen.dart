import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),

      appBar: AppBar(
        backgroundColor: const Color(0xFF174A8B),
        foregroundColor: Colors.white,
        title: const Text(
          'Seva Saathi',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: false,
      ),

      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Namaste! 👋',
              style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 5),

            const Text(
              'How can we help you today?',
              style: TextStyle(fontSize: 16, color: Colors.black54),
            ),

            const SizedBox(height: 25),

            // Voice Assistant Card
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(25),
              decoration: BoxDecoration(
                color: const Color(0xFF174A8B),
                borderRadius: BorderRadius.circular(20),
              ),

              child: Column(
                children: [
                  const Icon(Icons.mic, size: 55, color: Colors.white),

                  const SizedBox(height: 15),

                  const Text(
                    'Your Personal Government Assistant',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 8),

                  const Text(
                    'Speak naturally. We will help you with government forms.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white70),
                  ),

                  const SizedBox(height: 20),

                  ElevatedButton.icon(
                    onPressed: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(
                          content: Text('Voice assistant coming soon!'),
                        ),
                      );
                    },
                    icon: const Icon(Icons.mic),
                    label: const Text('Start Talking'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            const Text(
              'Popular Government Services',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 15),

            serviceCard(Icons.account_balance_wallet, 'Income Certificate'),

            serviceCard(Icons.home_work, 'Domicile Certificate'),

            serviceCard(Icons.assignment_ind, 'Caste Certificate'),

            serviceCard(Icons.credit_card, 'PAN Card'),
          ],
        ),
      ),
    );
  }

  Widget serviceCard(IconData icon, String title) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(icon, color: const Color(0xFF174A8B), size: 28),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: () {},
      ),
    );
  }
}
