// test/features/signin/presentation/pages/signin_screen_test.dart
import 'dart:convert';
import 'package:bloc_test/bloc_test.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:tmo_institution/core/services/media/media_service_interface.dart';
import 'package:tmo_institution/features/signin/domain/use_cases/sign_in_usecase.dart';
import 'package:tmo_institution/features/signin/presentation/bloc/signin_bloc.dart';
import 'package:tmo_institution/features/signin/presentation/pages/signin_screen.dart';
import 'package:tmo_institution/widgets/input_form_button.dart';
import 'package:tmo_institution/widgets/input_password_text_form_field.dart';
import 'package:tmo_institution/widgets/input_text_form_field.dart';

// ---------------------------------------------------------------------------
// Mock classes
// ---------------------------------------------------------------------------
class MockSignInBloc extends MockBloc<SignInEvent, SignInState> implements SignInBloc {}

class MockMediaService extends Mock implements MediaServiceInterface {}

class MockGoRouter extends Mock implements GoRouter {}

// Simple asset loader for test translations
class TestAssetLoader extends AssetLoader {
  @override
  Future<Map<String, dynamic>> load(String path, Locale locale) async {
    return {
      "label_welcome_back": "Welcome Back",
      "valid_msg_email": "Invalid Email",
      "valid_msg_password": "Short Password",
      "lable_contact_email": "Email",
      "label_profile_password": "Password",
      "btn_login": "Login",
      "label_sign_in_to_continue": "Sign in to continue",
      "validation_message_this_field_cannot_be_empty": "This field cannot be empty",
    };
  }
}

void main() {
  const emailTextFieldKey = Key('signin_email_text_field');
  const passwordTextFieldKey = Key('signin_password_text_field');

  late MockSignInBloc mockSignInBloc;
  late MockMediaService mockMediaService;
  late MockGoRouter mockGoRouter;
  final sl = GetIt.instance;

  setUpAll(() async {
    // Provide fallback values for mocktail.
    registerFallbackValue(SignInUser(SignInParams(email: '', password: '')));
    registerFallbackValue(SignInInitial());
    SharedPreferences.setMockInitialValues({});
  });

  setUp(() {
    mockSignInBloc = MockSignInBloc();
    mockMediaService = MockMediaService();
    mockGoRouter = MockGoRouter();

    when(() => mockSignInBloc.state).thenReturn(SignInInitial());
    whenListen(
      mockSignInBloc,
      Stream<SignInState>.fromIterable([SignInInitial()]),
    );

    sl.reset();
    sl.registerSingleton<MediaServiceInterface>(mockMediaService);
    sl.registerSingleton<GoRouter>(mockGoRouter);
  });

  tearDown(() {
    sl.reset();
  });

  // Helper to pump the widget under test.
  Future<void> pumpSignInScreen(WidgetTester tester) async {
    // Mock the device locale to avoid LateInitializationError in EasyLocalization
    // ignore: deprecated_member_use
    tester.binding.platformDispatcher.localeTestValue = const Locale('en', 'US');
    
    await tester.pumpWidget(
      EasyLocalization(
        supportedLocales: const [Locale('en')],
        path: 'assets/translations',
        fallbackLocale: const Locale('en'),
        startLocale: const Locale('en'),
        saveLocale: false,
        useOnlyLangCode: true,
        assetLoader: TestAssetLoader(),
        child: Builder(
          builder: (context) => MaterialApp(
            locale: context.locale,
            supportedLocales: context.supportedLocales,
            localizationsDelegates: context.localizationDelegates,
            home: BlocProvider<SignInBloc>.value(
              value: mockSignInBloc,
              child: const SignInScreen(),
            ),
          ),
        ),
      ),
    );
    await tester.pump();
    await tester.pumpAndSettle();
  }

  testWidgets('should display all initial UI components', (WidgetTester tester) async {
    await pumpSignInScreen(tester);
    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.byKey(emailTextFieldKey), findsOneWidget);
    expect(find.byKey(passwordTextFieldKey), findsOneWidget);
    expect(find.widgetWithText(InputFormButton, 'Login'), findsOneWidget);
  });

  testWidgets('should show validation error when email is invalid', (WidgetTester tester) async {
    await pumpSignInScreen(tester);
    // Enter invalid email.
    await tester.enterText(find.byKey(emailTextFieldKey), 'invalid-email');
    await tester.enterText(find.byKey(passwordTextFieldKey), 'Password123!');
    await tester.pump();
    // Tap login button.
    await tester.tap(find.widgetWithText(InputFormButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.text('Invalid Email'), findsOneWidget);
  });

  testWidgets('should show validation error when password is too short', (WidgetTester tester) async {
    await pumpSignInScreen(tester);
    await tester.enterText(find.byKey(emailTextFieldKey), 'test@example.com');
    await tester.enterText(find.byKey(passwordTextFieldKey), '123'); // too short
    
    // Unfocus to allow validator to run (logic in InputPasswordTextFormField disables validator when editing)
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    
    await tester.tap(find.widgetWithText(InputFormButton, 'Login'));
    await tester.pumpAndSettle();
    expect(find.text('Short Password'), findsOneWidget);
  });

  testWidgets('should add SignInUser event when login button is pressed with valid inputs', (WidgetTester tester) async {
    await pumpSignInScreen(tester);
    await tester.enterText(find.byKey(emailTextFieldKey), 'test@example.com');
    await tester.enterText(find.byKey(passwordTextFieldKey), 'Password123!');
    
    // Unfocus to ensure validator passes
    FocusManager.instance.primaryFocus?.unfocus();
    await tester.pump();
    
    await tester.tap(find.widgetWithText(InputFormButton, 'Login'));
    await tester.pumpAndSettle();
    verify(() => mockSignInBloc.add(any(that: isA<SignInUser>()))).called(1);
  });
}
