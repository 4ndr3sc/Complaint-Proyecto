import 'package:flutter/material.dart';

class CreatePqrPage extends StatefulWidget {
  const CreatePqrPage({super.key});

  @override
  State<CreatePqrPage> createState() => _CreatePqrPageState();
}

class _CreatePqrPageState extends State<CreatePqrPage> {
  // Lista de opciones de fallo
  final List<String> _tiposDeFalla = [
    'Falla de Señal',
    'Decodificador Dañado',
    'Cambio de Plan',
    'Error en Facturación',
    'Mala Atención al Cliente',
    'Solicitud de Traslado',
    'Reintegro de Dinero',
    'Suspensión Temporal'
  ];

  String? _selectedTipo;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Color(0xFF1A237E)),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Nueva Solicitud", style: TextStyle(color: Color(0xFF1A237E), fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Nueva Solicitud", style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1A237E))),
            const SizedBox(height: 5),
            const Text("Complete el formulario para registrar su PQR", style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),

            // Selector de Tipo de Solicitud
            const Text("Tipo de Solicitud", style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              decoration: _inputDecoration("Selecciona un tipo"),
              items: _tiposDeFalla.map((falla) {
                return DropdownMenuItem(value: falla, child: Text(falla));
              }).toList(),
              onChanged: (value) => setState(() => _selectedTipo = value),
            ),
            const SizedBox(height: 20),

            _buildLabelAndField("Asunto", "Ingresa el asunto"),
            const SizedBox(height: 20),

            _buildLabelAndField("Descripción", "Describe tu solicitud en detalle...", maxLines: 4),
            const SizedBox(height: 20),

            _buildLabelAndField("Teléfono de Contacto", "+34691181183"),
            const SizedBox(height: 20),

            _buildLabelAndField("Email de Contacto", "diego.torres@gmail.com"),
            const SizedBox(height: 40),

            // Botón Enviar
            SizedBox(
              width: double.infinity,
              height: 55,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF2962FF),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                ),
                onPressed: () {
                  // Aquí va la lógica de guardado en base de datos
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Solicitud enviada correctamente")),
                  );
                  Navigator.pop(context);
                },
                child: const Text("Enviar Solicitud", style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ),
          ],
        ),
      ),
    );
  }

  InputDecoration _inputDecoration(String hint) {
    return InputDecoration(
      hintText: hint,
      filled: true,
      fillColor: Colors.white,
      contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade300)),
      enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(10), borderSide: BorderSide(color: Colors.grey.shade300)),
    );
  }

  Widget _buildLabelAndField(String label, String hint, {int maxLines = 1}) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: const TextStyle(fontWeight: FontWeight.bold)),
        const SizedBox(height: 8),
        TextFormField(
          maxLines: maxLines,
          decoration: _inputDecoration(hint),
        ),
      ],
    );
  }
}