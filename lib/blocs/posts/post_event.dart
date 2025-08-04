import 'package:equatable/equatable.dart';

abstract class PostEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class FetchPosts extends PostEvent {}

class SearchPosts extends PostEvent {
  final String query;
  SearchPosts(this.query);

  @override
  List<Object?> get props => [query];
}

class FilterPostsByUserId extends PostEvent {
  final int userId;
  FilterPostsByUserId(this.userId);

  @override
  List<Object?> get props => [userId];
}
