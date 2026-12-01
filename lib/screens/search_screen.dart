import 'package:flutter/material.dart';
import 'package:news_app/providers/article_provider.dart';
import 'package:news_app/widgets/news_item.dart';
import 'package:provider/provider.dart';

class SearchScreen extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final provider = context.read<ArticleProvider>();
    return Scaffold(
      appBar: AppBar(title: const Text("search News")),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        child: Column(
          children: [
            SearchBar(
              hintText: "search here",
              onChanged: (value) async {
                await provider.searchBytitle(title: value);
              },
            ),

            Expanded(
              child: Consumer<ArticleProvider>(
                builder: (context, value, child) {
                  final data = value.searchModel?.articles;
                  if (data == null) {
                    return Center();
                  } else {
                    return ListView.builder(
                      itemCount: data.length,
                      itemBuilder: (context, index) {
                         return NewsItem(article: data[index]);
                      },
                    );
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
