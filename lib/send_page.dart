import 'package:flutter/material.dart';

class SendPage extends StatelessWidget {
  const SendPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Envoyer - 24Pay')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Numéro du destinataire', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const TextField(
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                prefixText: '+226 ',
                hintText: '70 00 00 00',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const Text('Montant', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            const TextField(
              keyboardType: TextInputType.number,
              decoration: InputDecoration(
                suffixText: 'FCFA',
                hintText: '25000',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 20),
            const ListTile(title: Text('Frais'), trailing: Text('0 FCFA')),
            const ListTile(title: Text('Total'), trailing: Text('25.000 FCFA', style: TextStyle(fontWeight: FontWeight.bold))),
            const SizedBox(height: 20),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {},
                child: const Text('Confirmer l\'envoi'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
