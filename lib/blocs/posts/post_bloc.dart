import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:http/http.dart' as http;
import 'post_event.dart';
import 'post_state.dart';
import '../../models/post_model.dart';

class PostBloc extends Bloc<PostEvent, PostState> {
  List<Post> _allPosts = [];

  PostBloc() : super(PostInitial()) {
    on<FetchPosts>(_onFetchPosts);
    on<SearchPosts>(_onSearchPosts);
    on<FilterPostsByUserId>(_onFilterByUserId);
  }

  Future<void> _onFetchPosts(FetchPosts event, Emitter<PostState> emit) async {
    emit(PostLoading());
    try {
      final response = await http.get(Uri.parse('https://jsonplaceholder.typicode.com/posts'));
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body) as List;
        _allPosts = data.map((json) => Post.fromJson(json)).toList();
        emit(PostLoaded(_allPosts));
      } else {
        emit(PostError('Failed to load posts'));
      }
    } catch (e) {
      emit(PostError('Error: $e'));
    }
  }

  void _onSearchPosts(SearchPosts event, Emitter<PostState> emit) {
    final filtered = _allPosts.where((post) {
      return post.title.toLowerCase().contains(event.query.toLowerCase()) ||
          post.body.toLowerCase().contains(event.query.toLowerCase());
    }).toList();
    emit(PostLoaded(filtered));
  }

  void _onFilterByUserId(FilterPostsByUserId event, Emitter<PostState> emit) {
    final filtered = _allPosts.where((post) => post.userId == event.userId).toList();
    emit(PostLoaded(filtered));
  }
}
