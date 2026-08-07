import 'package:hydrated_bloc/hydrated_bloc.dart';
import 'package:intro/constants/intro_keys.dart';

class IntroHydratedCubit extends HydratedCubit<bool> {
  IntroHydratedCubit() : super(false);

  final String isReview = '${IntroKeys.isIntroOpenedBefore}.${IntroKeys.version}';

  @override
  bool? fromJson(Map<String, dynamic> json) => json[isReview];

  @override
  Map<String, dynamic>? toJson(bool state) => {isReview: state};

  void saveIntroReviewStatus() => emit(true);
}
