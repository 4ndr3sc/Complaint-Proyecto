import 'package:flutter/material.dart';

class PqrHistoryPage extends StatelessWidget {
  const PqrHistoryPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        title: const Text("PQR y Soporte", style: TextStyle(color: Color(0xFF1A237E), fontWeight: FontWeight.bold)),
        iconTheme: const IconThemeData(color: Color(0xFF1A237E)),
      ),
      body: Column(
        children: [
          // Filtros Superiores
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                _buildFilterChip("Todos", true),
                _buildFilterChip("Pendiente", false),
                _buildFilterChip("En Progreso", false),
                _buildFilterChip("Cerrado", false),
              ],
            ),
          ),

          // Lista de PQR (
          Expanded(
            child: ListView(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              children: [
                _buildPqrCard(
                  id: "PQR-1770238724049",
                  title: "Señal",
                  date: "04/02/2026",
                  category: "Falla de Señal",
                  status: "Cerrado",
                  statusColor: Colors.blueGrey,
                ),
                _buildPqrCard(
                  id: "TICKET-2023000",
                  title: "Sin señal desde ayer",
                  date: "04/02/2026",
                  category: "Falla de Señal",
                  status: "Pendiente",
                  statusColor: Colors.orange,
                ),
              ],
            ),
          ),
        ],
      ),
      // Botón Flotante para nueva PQR
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.pushNamed(context, '/create_pqr'),
        backgroundColor: const Color(0xFF2962FF),
        child: const Icon(Icons.add, color: Colors.white),
      ),
    );
  }

  Widget _buildFilterChip(String label, bool isSelected) {
    return Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected ? const Color(0xFF2962FF) : Colors.white,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: isSelected ? Colors.transparent : Colors.grey.shade300),
      ),
      child: Text(
        label,
        style: TextStyle(color: isSelected ? Colors.white : Colors.grey, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildPqrCard({required String id, required String title, required String date, required String category, required String status, required Color statusColor}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 15),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(id, style: const TextStyle(color: Colors.grey, fontSize: 12)),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(color: statusColor, borderRadius: BorderRadius.circular(8)),
                child: Text(status, style: const TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 15),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(date, style: const TextStyle(color: Colors.grey)),
              Text(category, style: const TextStyle(color: Colors.grey)),
            ],
          ),
        ],
      ),
    );
  }
}