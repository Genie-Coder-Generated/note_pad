import 'package:user/domain/entities/user_entity.dart';
import 'package:user/view_models/user_selection_cubit/user_selection_cubit.dart';

extension UserSelectionExtension on UserSelectionCubit {
  UserEntity? get selectedUser {
    final state = this.state;
    return state is UserSelected ? state.userEntity : null;
  }
}
