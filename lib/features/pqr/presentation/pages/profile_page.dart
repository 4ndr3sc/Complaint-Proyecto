import 'package:flutter/material.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 60),
            // Foto de Perfil y Nombre
            const CircleAvatar(
              radius: 50,
              backgroundImage: NetworkImage('https://via.placeholder.com/150'),
            ),
            const SizedBox(height: 15),
            const Text(
              "Diego Torres",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A237E)),
            ),
            const Text("@diego_torres", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 10),
            const Text(
              "ACTIVO",
              style: TextStyle(color: Color(0xFF2E7D32), fontWeight: FontWeight.bold, letterSpacing: 1.2),
            ),
            const SizedBox(height: 30),

            // Contenedor de Información Personal
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 20),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10)],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Información Personal", style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const Text("Actualiza tus datos de contacto y dirección.", style: TextStyle(color: Colors.grey, fontSize: 13)),
                  const SizedBox(height: 20),

                  _buildProfileField("Nombre Completo", "Diego Torres"),
                  _buildProfileField("Correo Electrónico", "diego.torres@gmail.com"),
                  _buildProfileField("Número de Teléfono", "+34691181183"),
                  _buildProfileField("Dirección de Instalación", "Calle 1 #35-9, Ciudad Capital"),
                  _buildProfileField("Número de Cuenta", "CTA-1001", isEditable: false),

                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2962FF),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      onPressed: () {},
                      child: const Text("Guardar Cambios", style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ),
                ],
              ),
            ),

            // Botón Cerrar Sesión
            Padding(
              padding: const EdgeInsets.all(20),
              child: OutlinedButton.icon(
                style: OutlinedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  side: const BorderSide(color: Color(0xFFD32F2F)),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () => Navigator.pushReplacementNamed(context, '/'),
                icon: const Icon(Icons.logout, color: Color(0xFFD32F2F)),
                label: const Text("Cerrar Sesión", style: TextStyle(color: Color(0xFFD32F2F), fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileField(String label, String initialValue, {bool isEditable = true}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(label, style: const TextStyle(fontWeight: FontWeight.w500, color: Color(0xFF1A237E))),
          const SizedBox(height: 5),
          TextFormField(
            initialValue: initialValue,
            enabled: isEditable,
            decoration: InputDecoration(
              filled: true,
              fillColor: isEditable ? Colors.white : Colors.grey.shade100,
              contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 12),
              border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade300)),
              helperText: isEditable ? null : "Este campo no se puede modificar.",
            ),
          ),
        ],
      ),
    );
  }
}