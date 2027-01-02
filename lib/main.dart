import 'package:flutter/material.dart';

void main() => runApp(const Pay24App());

class Pay24App extends StatelessWidget {
  const Pay24App({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: '24Pay',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('24Pay')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.blue[900],
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Solde disponible', style: TextStyle(color: Colors.white70)),
                  SizedBox(height: 8),
                  Text('125.500 FCFA', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)),
                  Text('Bonjour, Bienvenue sur 24Pay', style: TextStyle(color: Colors.white)),
                ],
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: const [
                _Action(icon: Icons.send, label: 'Envoyer'),
                _Action(icon: Icons.download, label: 'Demander'),
                _Action(icon: Icons.add, label: 'Dépôt'),
                _Action(icon: Icons.money, label: 'Retrait'),
              ],
            ),
            const SizedBox(height: 20),
            const ListTile(title: Text('Payer ONEA'), leading: Icon(Icons.lightbulb)),
            const ListTile(title: Text('Payer SONABEL'), leading: Icon(Icons.flash_on)),
            const ListTile(title: Text('Payer Canal+'), leading: Icon(Icons.tv)),
          ],
        ),
      ),
    );
  }
}

class _Action extends StatelessWidget {
  final IconData icon;
  final String label;
  const _Action({required this.icon, required this.label});
  @override
  Widget build(BuildContext context) {
    return Column(children: [CircleAvatar(child: Icon(icon)), const SizedBox(height: 4), Text(label)]);
  }
}
