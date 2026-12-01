import 'package:flutter/material.dart';
import 'package:news_app/widgets/custom_card.dart';

class CategoryScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Choose a category")),
      body: Center(
        child: Container(
          width: 500,
          height: 500,
          child: GridView(
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
            ),
            children: [
              CustomCard(cat: "sports",color: const Color.fromARGB(255, 255, 200, 218),),
              CustomCard(cat: "politics",color: const Color.fromARGB(255, 230, 110, 150),),
              CustomCard(cat: "science",color: const Color.fromARGB(255, 99, 10, 40),),
              CustomCard(cat: "business",color: const Color.fromARGB(255, 255, 173, 200),),
            ],
          ),
        ),
      ),
    );
  }
}
