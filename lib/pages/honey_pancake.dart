import 'package:flutter/material.dart';

class HoneyPancakeDetailPage extends StatelessWidget {
  const HoneyPancakeDetailPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        iconTheme: IconThemeData(color: Colors.black),
        title: Text(
          'Honey Pancake',
          style: TextStyle(color: Colors.black),
        ),
      ),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Pancake Image
            Center(
              child: Image.asset(
                'assets/images/honey_pancake.png', // replace with your asset path
                height: 200,
              ),
            ),
            SizedBox(height: 20),

            // Preparation Time and Calories
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                Column(
                  children: [
                    Icon(Icons.timer, color: Colors.orange),
                    SizedBox(height: 4),
                    Text('30 mins'),
                  ],
                ),
                Column(
                  children: [
                    Icon(Icons.local_fire_department, color: Colors.red),
                    SizedBox(height: 4),
                    Text('180 kcal'),
                  ],
                ),
              ],
            ),
            SizedBox(height: 20),

            // Recipe Section
            Text(
              'Recipe',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              '1. Mix flour, eggs, milk, and a pinch of salt.\n'
                  '2. Heat a pan and pour a ladle of batter.\n'
                  '3. Cook until golden on both sides.\n'
                  '4. Drizzle honey on top and serve warm.',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
            SizedBox(height: 20),

            // Nutrition Info
            Text(
              'Nutritional Information',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 8),
            Text(
              'Calories: 180 kcal\n'
                  'Carbohydrates: 30 g\n'
                  'Protein: 5 g\n'
                  'Fat: 3 g\n'
                  'Sugar: 12 g',
              style: TextStyle(fontSize: 16, height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}
