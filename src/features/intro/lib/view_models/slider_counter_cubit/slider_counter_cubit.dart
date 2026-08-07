import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'slider_counter_state.dart';

class SliderCounterCubit extends Cubit<int> {
  SliderCounterCubit() : super(0);

  void onPageChanged(int index) => emit(index);
}
