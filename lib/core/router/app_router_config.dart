import 'package:auto_route/auto_route.dart';

import 'app_router_config.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Page|Screen,Route')
class AppRouter extends RootStackRouter {
  AppRouter();

  @override
  List<AutoRoute> get routes => [
    AutoRoute(
      page: HomeRoute.page,
      path: '/',
      // children: [AutoRoute(page: ArchiveRoute.page, path: 'archive')],
    ),
    // AutoRoute(page: ArchiveRoute.page, path: '/archive'),
  ];
}

// class AuthGuard extends AutoRouteGuard {
//   final AuthCubit authCubit;

//   AuthGuard(this.authCubit);

//   @override
//   void onNavigation(NavigationResolver resolver, StackRouter router) {
//     try {
//       final isAuthenticated = authCubit.state is AuthLoaded;
//       if (isAuthenticated) {
//         resolver.next();
//       } else {
//         resolver.redirectUntil(const LogInRoute());
//       }
//     } catch (e, st) {
//       debugPrint('[AuthGuard] error: $e\n$st');
//     }
//   }
// }
