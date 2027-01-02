import 'package:flutter/material.dart';

class BillsPage extends StatelessWidget {
  const BillsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Payer une facture - 24Pay')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: const [
          ListTile(leading: Text('💡', style: TextStyle(fontSize: 28)), title: Text('ONEA - Eau')),
          ListTile(leading: Text('⚡', style: TextStyle(fontSize: 28)), title: Text('SONABEL - Electricite')),
          ListTile(leading: Text('📺', style: TextStyle(fontSize: 28)), title: Text('Canal+ / DSTV')),
          ListTile(leading: Text('📱', style: TextStyle(fontSize: 28)), title: Text('Credit Orange / Moov')),
        ],
      ),
    );
  }
}
