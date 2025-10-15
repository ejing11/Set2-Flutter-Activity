import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, String>> pets = [
    {'name': 'Buddy', 'type': 'Dog'},
    {'name': 'Mitten', 'type': 'Cat'},
    {'name': 'Chirpy', 'type': 'Bird'},
    {'name': 'Nemo', 'type': 'Fish'},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.brown[200],
        appBar: AppBar(
          title: Text('Fur Babies', style: TextStyle(color: Colors.white)),
          backgroundColor: Colors.brown,
        ),

        body: ListView.builder(
          itemCount: pets.length,
          itemBuilder: (context, index) {
            final pet = pets[index];
            final name = pet['name'] ?? '';
            final type = pet['type'] ?? '';
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: ListTile(
                leading: const Icon(Icons.pets),
                title: Text(name),
                subtitle: Text(type),
                trailing: TextButton(
                  child: const Text('Adopt'),
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('You adopted $name!')),
                    );
                  },
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('You selected $name – $type.')),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}
