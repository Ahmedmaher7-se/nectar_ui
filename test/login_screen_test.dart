import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nectar_ui/core/widgets/main_button.dart';
import 'package:nectar_ui/features/auth/pages/login_screen.dart';

// Builds only the login screen inside a MaterialApp, on a tall fake screen
// so that every widget is visible without scrolling.
Future<void> pumpLogin(WidgetTester tester) async {
  tester.view.physicalSize = const Size(1080, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);

  await tester.pumpWidget(const MaterialApp(home: LoginScreen()));
  await tester.pump();
}

void main() {
  testWidgets('login screen shows its texts', (tester) async {
    await pumpLogin(tester);

    // "Login" appears twice: the title and the button
    expect(find.text('Login'), findsWidgets);
    expect(find.text('Enter your emails and password'), findsOneWidget);
    expect(find.text('Email'), findsWidgets);
    expect(find.text('Password'), findsWidgets);
    expect(find.text('Forgot Password?'), findsOneWidget);
    expect(find.text("Don't have an account?"), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });

  testWidgets('shows an error when the email is empty', (tester) async {
    await pumpLogin(tester);

    await tester.tap(find.byType(MainButton));
    await tester.pump();

    expect(find.text('Please enter your email'), findsOneWidget);
  });

  testWidgets('shows an error when the email is not valid', (tester) async {
    await pumpLogin(tester);

    await tester.enterText(find.byType(TextFormField).first, 'abc');
    await tester.tap(find.byType(MainButton));
    await tester.pump();

    expect(find.text('Please enter a valid email'), findsOneWidget);
  });
}


