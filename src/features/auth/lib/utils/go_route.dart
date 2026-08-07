import 'package:auth/utils/route_type.dart';
import 'package:navigation_without_context/navigation_without_context.dart';

void goRoute({
  required String routePath,
  RouteType routeType = RouteType.pushAndRemoveUntil,
}) {
  /// go to defined route page
  if (routeType == RouteType.pushReplacement) {
    navigator.pushReplacementNamed(routePath);
  } else if (routeType == RouteType.pushAndRemoveUntil) {
    navigator.pushNamedAndRemoveUntil(routePath);
  }
}
