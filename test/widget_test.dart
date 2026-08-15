import 'package:flutter_test/flutter_test.dart';
import 'package:g_02/app.dart';


void main() {
  testWidgets('app starts on the login screen', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Welcome Back'), findsOneWidget);
    expect(find.text('Login'), findsOneWidget);
    expect(find.text('Sign Up'), findsOneWidget);
  });
}