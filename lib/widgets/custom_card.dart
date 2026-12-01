import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/screens/home_screen.dart';
import 'package:provider/provider.dart';

class CustomCard extends StatelessWidget {
  final String cat;
  final Color color;

  const new({super.key, required this.cat, required this.color});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ArticleProvider>();

    return InkWell(
      onTap: () {
        provider.dataModel = null;

        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => HomeScreen(cat: cat)),
        );
      },
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: color,
        ),

        child: Card(
          color: color,
          child: Center(child: Text("$cat")),
        ),
      ),
    );
  }
}
