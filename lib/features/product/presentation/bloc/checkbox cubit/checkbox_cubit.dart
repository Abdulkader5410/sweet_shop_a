import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'checkbox_state.dart';

class CheckboxLargeCubit extends Cubit<bool> {
  CheckboxLargeCubit() : super(false);

  void toggle() {
    emit(!state);
  }

  void setFalse() {
    emit(false);
  }
}

class CheckboxMiddleCubit extends Cubit<bool> {
  CheckboxMiddleCubit() : super(false);

  void toggle() {
    emit(!state);
  }

  void setFalse() {
    emit(false);
  }
}

class CheckboxSmallCubit extends Cubit<bool> {
  CheckboxSmallCubit() : super(false);

  void toggle() {
    emit(!state);
  }

  void setFalse() {
    emit(false);
  }
}
