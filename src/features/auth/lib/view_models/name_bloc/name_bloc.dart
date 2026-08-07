import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/widgets.dart';
import 'package:submission_state/view_models/base_bloc/base_bloc.dart';
import 'package:rxdart/rxdart.dart';
import 'package:i_validator/i_validator.dart';

part 'name_event.dart';
part 'name_state.dart';

class NameBloc extends Bloc<NameEvent, NameState>
    with ValidatorMixin
    implements BaseBloc {
  NameBloc() : super(NameInitial());
  // {
  //   on<NameChanged>((event, emit) async {
  //     await _onNameChanged(event, emit);
  //   });
  // }
  //
  // Future<void> _onNameChanged(
  //     NameChanged event, Emitter<NameState> emit) async {
  //   emit(NameLoaded(name: event.name));
  //   // emit(state.copyWith(name: _nameController.value));
  // }

  // rx dart
  final BehaviorSubject<String> nameController = BehaviorSubject<String>();
  final TextEditingController nameFieldController = TextEditingController();
  //Set data
  String? onChangedName(String? name) {
    nameController.sink.add(name ?? '');
    return null;
  }

  // Get data
  Stream<String> get nameStream =>
      nameController.stream.transform(requiredFieldValidator);

  @override
  void dispose() {
    nameController.close();
  }
}
