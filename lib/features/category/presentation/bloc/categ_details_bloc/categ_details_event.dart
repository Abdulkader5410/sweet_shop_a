
import 'package:equatable/equatable.dart';

sealed class CategDetailsEvent extends Equatable {
  const CategDetailsEvent();

  @override
  List<Object> get props => [];
}


class GetCategDetailsEvent extends CategDetailsEvent {
  final String id;
  const GetCategDetailsEvent({required this.id});
  @override
  List<Object> get props => [];
}
