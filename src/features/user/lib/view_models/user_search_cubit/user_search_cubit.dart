import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';
import 'package:user/user.dart';
import 'package:user/utils/search_users.dart';

part 'user_search_state.dart';

class UserSearchCubit extends Cubit<UserSearchState> {
  UserSearchCubit({required this.userListCubit}) : super(UserSearchInitial());

  final UserListCubit userListCubit;

  Future<void> filterUsers(final String? txt) async {
    final String? query = txt?.trim();
    debugPrint('UserSearchCubit | filterUsers | query: $query');

    // Check if the User list is available in the UserListLoaded state
    if (userListCubit.state is UserListLoaded) {
      final List<UserEntity> allUsers =
          (userListCubit.state as UserListLoaded).userList;

      // Perform the search
      final userSearchList = searchUsers(allUsers: allUsers, query: query);

      emit(UserSearchListLoaded(userSearchList: userSearchList));
    }
  }
}
