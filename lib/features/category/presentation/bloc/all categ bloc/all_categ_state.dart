part of 'all_categ_bloc.dart';

sealed class CategState extends Equatable {
  const CategState();

  @override
  List<Object> get props => [];
}

final class AllCategInitial extends CategState {}

class LoadingAllCategState extends CategState {
  @override
  List<Object> get props => [];
}

class LoadedAllCategState extends CategState {
  final CategResEntity categs;

  const LoadedAllCategState({required this.categs});
  @override
  List<Object> get props => [];
}



class SeaCategState extends CategState {
  final List<dynamic> seaCategs;

  const SeaCategState({required this.seaCategs});
  @override
  List<Object> get props => [];
}


class ErrorAllCategState extends CategState {
  final String errMsg;

  const ErrorAllCategState({required this.errMsg});
  @override
  List<Object> get props => [];
}

