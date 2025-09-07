part of 'all_categ_bloc.dart';

sealed class CategEvent extends Equatable {
  const CategEvent();

  @override
  List<Object> get props => [];
}

class GetAllCategEvent extends CategEvent {
  @override
  List<Object> get props => [];
}

class SearchCategEvent extends CategEvent {
  final String word;
  const SearchCategEvent({required this.word});
  @override
  List<Object> get props => [];
}
