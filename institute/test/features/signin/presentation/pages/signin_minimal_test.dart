import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tmo_institution/features/signin/presentation/pages/signin_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:bloc_test/bloc_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:tmo_institution/features/signin/presentation/bloc/signin_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:tmo_institution/core/services/media/media_service_interface.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:shared_preferences/shared_preferences.dart';

class MockSignInBloc extends MockBloc<SignInEvent, SignInState> implements SignInBloc {}
class MockMediaService extends Mock implements MediaServiceInterface {}
class MockGoRouter extends Mock implements GoRouter {}

void main() {
  final sl = GetIt.instance;

  setUpAll(() {
    SharedPreferences.setMockInitialValues({});
  });

  setUp(() {
    sl.reset();
    sl.registerSingleton<MediaServiceInterface>(MockMediaService());
    sl.registerSingleton<GoRouter>(MockGoRouter());
  });

  testWidgets('Minimal test to see what is rendered', (WidgetTester tester) async {
    final mockSignInBloc = MockSignInBloc();
    when(() => mockSignInBloc.state).thenReturn(SignInInitial());

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<SignInBloc>.value(
          value: mockSignInBloc,
          child: const SignInScreen(),
        ),
      ),
    );

    await tester.pump();
    debugDumpApp();
    
    // Check if the screen title or something is found
    expect(find.byType(SignInScreen), findsOneWidget);
  });
}
