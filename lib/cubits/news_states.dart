import 'package:newsapp/newsmodel.dart';

abstract class NewsStates {}

class NewsInitialStates extends NewsStates {}

class NewsLoadingStates extends NewsStates {}

class NewsLoadedStates extends NewsStates {
  final NewsModel newsModel;
  NewsLoadedStates({required this.newsModel});
}

class NewsErrorStates extends NewsStates {
  final String error;
  NewsErrorStates({required this.error});
}
