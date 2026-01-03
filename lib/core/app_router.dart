import 'package:go_router/go_router.dart';
import 'package:unifinder/features/admission/admission_page.dart';
import 'package:unifinder/features/profile/profile_page.dart';
import 'package:unifinder/features/recommendations/recommendations_page.dart';
import 'package:unifinder/features/test/test_flow_page.dart';
import 'package:unifinder/features/test/riasec_v2_flow_page.dart';
import 'package:unifinder/features/universities/universities_page.dart';
import 'package:unifinder/features/universities/university_detail_page.dart';
import 'package:unifinder/features/universities/program_detail_page.dart';
import 'package:unifinder/ui/home_page.dart';
import 'package:unifinder/ui/root_shell.dart';

GoRouter createRouter() {
  return GoRouter(
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) => RootShell(shell: navigationShell),
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'home',
                builder: (context, state) => const HomePage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/recommendations',
                name: 'recommendations',
                builder: (context, state) => const RecommendationsPage(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/universities',
                name: 'universities',
                builder: (context, state) => const UniversitiesPage(),
                routes: [
                  GoRoute(
                    path: 'detail/:id',
                    name: 'university-detail',
                    builder: (context, state) => UniversityDetailPage(universityId: state.pathParameters['id']!),
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/profile',
                name: 'profile',
                builder: (context, state) => const ProfilePage(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(
        path: '/test',
        name: 'test',
        builder: (context, state) => const TestFlowPage(),
      ),
      GoRoute(
        path: '/riasec-v2',
        name: 'riasec-v2',
        builder: (context, state) => const RiasecV2FlowPage(),
      ),
      GoRoute(
        path: '/admission/:id',
        name: 'admission-detail',
        builder: (context, state) => AdmissionPage(universityId: state.pathParameters['id']!),
      ),
      GoRoute(
        path: '/program/:id',
        name: 'program-detail',
        builder: (context, state) => ProgramDetailPage(programId: state.pathParameters['id']!),
      ),
    ],
  );
}
