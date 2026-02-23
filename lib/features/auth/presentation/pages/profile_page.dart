import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Mi Perfil", style: TextStyle(color: Color(0xFF1A237E), fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const Center(
              child: CircleAvatar(
                radius: 60,
                backgroundImage: NetworkImage('https://via.placeholder.com/150'),
              ),
            ),
            const SizedBox(height: 20),
            const Text("Diego Torres", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
            const Text("ACTIVO", style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold)),
            const SizedBox(height: 30),
            _buildProfileField("Nombre", "Diego Torres"),
            _buildProfileField("Teléfono", "+34 691 181 183"),
            _buildProfileField("Dirección", "Calle 1 #35-9"),
            _buildProfileField("Cuenta", "CTA-1001", isReadOnly: true),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: OutlinedButton(
                onPressed: () => Navigator.pushNamedAndRemoveUntil(context, '/', (route) => false),
                style: OutlinedButton.styleFrom(side: const BorderSide(color: Colors.red)),
                child: const Text("Cerrar Sesión", style: TextStyle(color: Colors.red)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileField(String label, String value, {bool isReadOnly = false}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: TextFormField(
        initialValue: value,
        readOnly: isReadOnly,
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: isReadOnly ? Colors.grey[200] : Colors.white,
          border: const OutlineInputBorder(),
        ),
      ),
    );
  }
}