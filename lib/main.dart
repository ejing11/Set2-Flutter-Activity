import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

// Main Application
class MyApp extends StatelessWidget {
  const MyApp({Key? key}) : super(key: key);

  // List of pets (sample data)
  final List<Map<String, String>> pets = const [
    {'name': 'Buddy', 'type': 'Dog'},
    {'name': 'Mitten', 'type': 'Cat'},
    {'name': 'Chirpy', 'type': 'Bird'},
    {'name': 'Nemo', 'type': 'Fish'},
  ];

  // Function that handles adoption (passed down to widgets)
  void adoptPet(BuildContext context, String name) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('You adopted $name!')));
  }

  // Function that handles viewing details (also passed down)
  void viewPetDetails(BuildContext context, String name, String type) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text('You selected $name – $type.')));
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.brown[200],
        appBar: AppBar(
          title: const Text(
            'Fur Babies',
            style: TextStyle(color: Colors.white),
          ),
          backgroundColor: Colors.brown,
        ),

        // List of pets using custom widget and function parameters
        body: ListView.builder(
          itemCount: pets.length,
          itemBuilder: (context, index) {
            final pet = pets[index];
            final name = pet['name'] ?? '';
            final type = pet['type'] ?? '';

            // Passing functions as parameters to the custom widget
            return PetCard(
              name: name,
              type: type,
              onAdopt: () => adoptPet(context, name),
              onTap: () => viewPetDetails(context, name, type),
            );
          },
        ),
      ),
    );
  }
}

// Custom Widget (Extracted from main body)
class PetCard extends StatelessWidget {
  final String name;
  final String type;
  final VoidCallback onAdopt;
  final VoidCallback onTap;

  const PetCard({
    Key? key,
    required this.name,
    required this.type,
    required this.onAdopt,
    required this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
      child: ListTile(
        leading: const Icon(Icons.pets, color: Colors.brown),
        title: Text(
          name,
          style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
        ),
        subtitle: Text(type),
        trailing: TextButton(
          child: const Text('Adopt'),
          onPressed: onAdopt, // Function passed from parent
        ),
        onTap: onTap, // Function passed from parent
      ),
    );
  }
}
