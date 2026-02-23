import 'package:flutter/material.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Planes Disponibles")),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          _cardPlan("Solo WiFi", "50 MB Satelital", "\$50.000", Icons.wifi, Colors.blue),
          _cardPlan("Solo Televisión", "120 canales HD", "\$40.000", Icons.tv, Colors.orange),
          _cardPlan("WiFi + TV", "Combo Total Hogar", "\$80.000", Icons.auto_awesome, Colors.purple),
        ],
      ),
    );
  }

  Widget _cardPlan(String t, String s, String p, IconData i, Color c) {
    return Card(
      margin: const EdgeInsets.only(bottom: 15),
      child: ListTile(
        leading: Icon(i, color: c, size: 30),
        title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(s),
        trailing: Text(p, style: TextStyle(color: c, fontWeight: FontWeight.bold)),
      ),
    );
  }
}