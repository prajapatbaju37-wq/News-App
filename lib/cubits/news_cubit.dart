import 'dart:convert';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:newsapp/cubits/news_states.dart';
import 'package:http/http.dart' as http;
import 'package:newsapp/newsmodel.dart';

class NewsCubit extends Cubit<NewsStates> {
  NewsCubit() : super(NewsInitialStates());

  news({required String query}) async {
    try {
      emit(NewsLoadingStates());
      final response = await http.get(
        Uri.parse(
          'https://newsapi.org/v2/everything?q=$query&from=2025-11-17&sortBy=publishedAt&apiKey=039196353c96403f83566dc030ad5c33',
        ),
        headers: {'Content-Type': 'application/json'},
      );
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final newsModel = NewsModel.fromJson(data);
        emit(NewsLoadedStates(newsModel: newsModel));
      } else {
        emit(NewsErrorStates(error: response.body.toString()));
      }
    } catch (ex) {
      emit(NewsErrorStates(error: ex.toString()));
    }
  }
}
