import 'package:flutter/material.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intro/view_models/intro_hydrated_cubit/intro_hydrated_cubit.dart';
import 'package:intro/view_models/slider_counter_cubit/slider_counter_cubit.dart';
import 'package:provider/single_child_widget.dart';

// ---- Intro ----
late IntroHydratedCubit _introHydratedCubit;
late SliderCounterCubit _sliderCounterCubit;


void initIntroBlocProvider() {
  // ---- Intro Init ------
  _introHydratedCubit = sl<IntroHydratedCubit>();
  _sliderCounterCubit = sl<SliderCounterCubit>();
}

void disposeIntroBlocProvider() {
  // ---- Intro Dispose ------
  _introHydratedCubit.close();
  _sliderCounterCubit.close();

}

List<SingleChildWidget> introBlocProviders = [
  // ---- Intro Bloc Provider ------
  BlocProvider<IntroHydratedCubit>(create: (BuildContext context) => _introHydratedCubit),
  BlocProvider<SliderCounterCubit>(create: (BuildContext context) => _sliderCounterCubit),

];
