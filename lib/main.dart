import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_application_activity3/firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options:
        DefaultFirebaseOptions.currentPlatform, // Usa tu firebase_options.dart
  );
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(), // Pantalla simple con el botón
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> _guardarCitaDemo(BuildContext context) async {
    await FirebaseFirestore.instance.collection('citas_prueba').add({
      'paciente': 'Erick Estrella',
      'sintoma': 'Dolor de cabeza',
      'fecha': '2025-09-30',
    });
    if (context.mounted) {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Cita guardada ✅')));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Demo Firestore')),
      body: Column(
        children: [
          ElevatedButton(
            onPressed: () => _guardarCitaDemo(context),
            child: const Text('Guardar cita demo'),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: FirebaseFirestore.instance.collection('citas_prueba').snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text('Error: ${snapshot.error}'));
                }
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                  return const Center(child: Text('No hay citas guardadas.'));
                }

                final citas = snapshot.data!.docs;

                return ListView.builder(
                  itemCount: citas.length,
                  itemBuilder: (context, index) {
                    final cita = citas[index].data() as Map<String, dynamic>;
                    return ListTile(
                      title: Text('Paciente: ${cita['paciente']}'),
                      subtitle: Text('Síntoma: ${cita['sintoma']}'),
                      trailing: Text('Fecha: ${cita['fecha']}'),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
