import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:news_app/models/article_model.dart';
import 'package:news_app/services/articles_service.dart';

class ArticleProvider extends ChangeNotifier {
  Articles? dataModel;
  Articles? searchModel;

  Future<void> getNews({required String cat}) async {
    dataModel = await ArticlesService.fetchData(category: cat);
    notifyListeners();
  }

  Future<void> searchBytitle({required String title}) async {
    searchModel = await ArticlesService.searchBytitle(title: title);
    notifyListeners();
  }
}
