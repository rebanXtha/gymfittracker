import 'package:flutter/material.dart';

void main() {
  runApp(const GymFitApp());
}

class GymFitApp extends StatelessWidget {
  const GymFitApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'GymFit',
      home: GymHomePage(),
    );
  }
}

class GymHomePage extends StatelessWidget {
  GymHomePage({super.key});

  final List<Map<String, String>> workouts = [
    {"name": "Bench Press", "category": "Chest"},
    {"name": "Squat", "category": "Legs"},
    {"name": "Deadlift", "category": "Back"},
    {"name": "Push Up", "category": "Chest"},
    {"name": "Pull Up", "category": "Back"},
    {"name": "Running", "category": "Cardio"},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              color: Colors.blue,
              child: const Center(
                child: Text(
                  "GYMFIT",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            // Search Bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Search Workout",
                  prefixIcon: const Icon(Icons.search),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 30),

            // Categories
            const Text(
              "Categories",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 10),

            Wrap(
              spacing: 10,
              children: const [
                Chip(label: Text("Chest")),
                Chip(label: Text("Back")),
                Chip(label: Text("Legs")),
                Chip(label: Text("Cardio")),
                Chip(label: Text("Shoulders")),
              ],
            ),

            const SizedBox(height: 30),

            const Text(
              "Popular Workouts",
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),

            const SizedBox(height: 20),

            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              padding: const EdgeInsets.all(20),
              itemCount: workouts.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (context, index) {
                return Card(
                  elevation: 5,
                  child: Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Icon(Icons.fitness_center, size: 40),
                        const SizedBox(height: 10),
                        Text(
                          workouts[index]["name"]!,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(workouts[index]["category"]!),
                      ],
                    ),
                  ),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}
