import 'package:flutter/material.dart';

class QrPage extends StatelessWidget {
  const QrPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payer Marchand - 24Pay')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              height: 200,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Center(
                child: Icon(Icons.qr_code_2, size: 120, color: Colors.blue),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Boutique Chez Awa - Ouagadougou', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
            const SizedBox(height: 16),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                labelText: 'Montant à payer',
                suffixText: 'FCFA',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Payer 5.500 FCFA'),
              ),
            ),
            const SizedBox(height: 12),
            const Text('Paiement sécurisé 24Pay', style: TextStyle(color: Colors.grey)),
          ],
        ),
      ),
    );
  }
}
