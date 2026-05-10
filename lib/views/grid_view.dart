import 'package:flutter/material.dart';

class GridViewScreen extends StatelessWidget {
  const GridViewScreen({super.key});

  final List<Map<String, dynamic>> items = const [

    {
      'image': 'assets/images/food1.jpg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food2.jpeg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food3.jpeg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food4.jpeg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food5.jpeg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food6.jpeg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food7.jpeg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food8.jpeg',
      'name': 'Sample Menu',
    },

    {
      'image': 'assets/images/food9.jpeg',
      'name': 'Sample Menu',
    },
  ];

  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: Colors.white,

      appBar: AppBar(
        backgroundColor: Colors.blue,
        centerTitle: true,

        title: const Text(
          'Grid View Screen',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: Padding(
        padding: const EdgeInsets.all(10),

        child: GridView.builder(

          itemCount: items.length,

          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(

            crossAxisCount: 3,
            crossAxisSpacing: 10,
            mainAxisSpacing: 10,
            childAspectRatio: 0.9,
          ),

          itemBuilder: (context, index) {

            return Container(

              decoration: BoxDecoration(
                color: Colors.blue.shade50,
                borderRadius: BorderRadius.circular(15),
              ),

              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,

                children: [

                  CircleAvatar(
                    radius: 35,
                    backgroundImage: AssetImage(
                      items[index]['image'],
                    ),
                  ),

                  const SizedBox(height: 10),

                  Text(
                    items[index]['name'],

                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}