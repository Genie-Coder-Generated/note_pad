import 'dart:io';

import 'package:bloc/bloc.dart';
import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:user/applications/data/models/user_query.dart';

import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/get_user.dart';

part 'user_state.dart';

class UserCubit extends Cubit<UserState> {
  final GetUser getUser;
  UserCubit({required this.getUser})
      : super(UserInitial());

  Future<void> loadUser(String userId) async {
    try {
      emit(UserLoading());
      final Either<IFailure, UserEntity> eitherResponse =
          await getUser(UserQuery(userId: userId));

      _checkGetUserReport(eitherResponse);
    } on SocketException catch (e) {
      String message = e.message;
      debugPrint(
          'UserCubit | loadUser | SocketException error: ${e.toString()}');
      emit(UserLoadingFailed(message: message));
    } catch (e) {
      debugPrint('UserCubit | loadUser | error: ${e.toString()}');
      emit(const UserLoadingFailed(message: 'Ops! Something wrong'));
    }
  }

  void _checkGetUserReport(
      final Either<IFailure, UserEntity> eitherResponse) {
    eitherResponse.fold((IFailure l) {
      // check error message
      final String message = mapFailureToMessage(l);
      debugPrint(
          'UserCubit | _checkGetUserReport | \nerror: $message');
      emit(UserLoadingFailed(message: message));
    }, (UserEntity userEntity) {
      // check userEntity
      debugPrint(
          'UserCubit | _checkGetUserReport | report:  userEntity');
      emit(UserLoaded(user: userEntity));
    });
  }
}
