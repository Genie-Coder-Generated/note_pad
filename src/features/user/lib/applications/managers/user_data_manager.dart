import 'package:user/applications/data/models/user_delete_data.dart';
import 'package:user/applications/data/models/user_form_data.dart';
import 'package:user/constants/user_txt_const.dart';
import 'package:user/domain/usecases/delete_user.dart';
import 'package:user/domain/usecases/save_user.dart';
import 'package:user/domain/usecases/update_user.dart';
import 'package:exception_type/exception_type.dart';
import 'package:i_tdd/i_tdd.dart';
import 'package:dartz/dartz.dart';

class UserDataManager {
  final SaveUser saveUser;
  final UpdateUser updateUser;
  final DeleteUser deleteUser;

  UserDataManager({
    required this.saveUser,
    required this.updateUser,
    required this.deleteUser,
  });

  Future<String?> saveUserInfo({
    required UserFormData userFormData,
  }) async {
    final Either<IFailure, String> eitherResponse = await saveUser(
      userFormData,
    );

    return eitherResponse.handleReport(
      successMsg: UserTxtConst.userSavedSuccessfully,
    );
  }

  Future<void> updateUserInfo({
    required UserFormData userFormData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await updateUser(
      userFormData,
    );

    eitherResponse.handleReport(
      successMsg: UserTxtConst.userUpdatedSuccessfully,
    );
  }

  Future<void> deleteUserInfo({
    required UserDeleteData userDeleteData,
  }) async {
    final Either<IFailure, bool> eitherResponse = await deleteUser(
      userDeleteData,
    );

    eitherResponse.handleReport(
      successMsg: UserTxtConst.userDeletedSuccessfully,
    );
  }
}
