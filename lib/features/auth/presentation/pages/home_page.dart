import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
    if (index == 1) Navigator.pushNamed(context, '/pqr_history');
    if (index == 2) Navigator.pushNamed(context, '/billing');
    if (index == 3) Navigator.pushNamed(context, '/profile');
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 25),
              _buildActivePlanBanner(), // Imagen principal que lleva a servicios
              const SizedBox(height: 30),
              GridView.count(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisCount: 2,
                crossAxisSpacing: 15,
                mainAxisSpacing: 15,
                childAspectRatio: 1.5,
                children: [
                  _menuOption(Icons.add_circle, "Nuevo PQR", Colors.blue, '/create_pqr'),
                  _menuOption(Icons.list_alt, "Mis Casos", Colors.green, '/pqr_history'),
                  _menuOption(Icons.grid_view, "Catálogo", Colors.purple, '/services'), // Catálogo -> Servicios
                  _menuOption(Icons.receipt_long, "Facturación", Colors.red, '/billing'),
                ],
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color(0xFF1A237E),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.chat_bubble_outline), label: "PQR"),
          BottomNavigationBarItem(icon: Icon(Icons.receipt_long), label: "Facturas"),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: "Perfil"),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text("Hola, Diego Torres", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1A237E))),
          Text("SateliteConnect App", style: TextStyle(color: Colors.grey)),
        ]),
        // El logo circular de tu imagen
        Container(
          width: 50, height: 50,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(color: Colors.yellow, width: 2),
            image: const DecorationImage(image: NetworkImage('https://via.placeholder.com/150')), // Aquí va tu logo
          ),
        ),
      ],
    );
  }

  Widget _buildActivePlanBanner() {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, '/services'),
      child: Container(
        height: 160,
        width: double.infinity,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(15),
          image: const DecorationImage(
            image: NetworkImage('https://images.unsplash.com/photo-1512428559083-a400a3b8463a?w=500'),
            fit: BoxFit.cover,
          ),
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            gradient: const LinearGradient(begin: Alignment.bottomCenter, colors: [Colors.black87, Colors.transparent]),
          ),
          padding: const EdgeInsets.all(15),
          child: const Column(mainAxisAlignment: MainAxisAlignment.end, crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text("Plan Básico Familiar", style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold)),
            Text("Explorar más planes", style: TextStyle(color: Colors.white70)),
          ]),
        ),
      ),
    );
  }

  Widget _menuOption(IconData icon, String label, Color color, String route) {
    return InkWell(
      onTap: () => Navigator.pushNamed(context, route),
      child: Container(
        decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(15), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 5)]),
        child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: color, size: 30), const SizedBox(height: 8), Text(label)]),
      ),
    );
  }
}