import 'package:flutter_bloc/flutter_bloc.dart';

import '../models/news_model.dart';
import '../services/news_service.dart';

part 'news_state.dart';

class NewsCubit extends Cubit<NewsState> {
  final NewsService service;

  NewsCubit(this.service) : super(NewsInitial());

  Future<void> fetchNews() async {
    try {
      emit(NewsLoading());

      final news = await service.getNews();

      emit(NewsLoaded(news));
    } catch (e) {
      emit(NewsError(e.toString()));
    }
  }
}