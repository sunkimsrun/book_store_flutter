import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:my_project/data/static_data.dart';
import 'package:my_project/main.dart';
import 'package:my_project/screens/book_detail_screen.dart';
import 'package:my_project/screens/contact_us_screen.dart';
import 'package:my_project/screens/home_screen.dart';
import 'package:my_project/screens/privacy_policy_screen.dart';
import 'package:my_project/state/app_state.dart';
import 'package:my_project/theme/app_theme.dart';
import 'package:my_project/widgets/recommended_card.dart';
import 'package:my_project/widgets/safe_image.dart';

void main() {
  testWidgets('Book Store app smoke test', (WidgetTester tester) async {
    await tester.pumpWidget(const BookStoreApp());
    expect(find.text('Welcome to Book Store'), findsOneWidget);
  });

  testWidgets('small missing images use a compact placeholder', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: SafeImage(
            assetPath: 'missing-image.png',
            width: 20,
            height: 20,
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(tester.takeException(), isNull);
  });

  testWidgets('catalog fits a phone and search filters books', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final state = AppState();
    addTearDown(state.dispose);
    await tester.pumpWidget(
      AppStateScope(
        appState: state,
        child: MaterialApp(
          theme: AppTheme.lightTheme,
          home: const HomeScreen(),
        ),
      ),
    );
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).first, 'no such book');
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('No books found. Try a different search or genre.'),
      300,
      scrollable: find.byType(Scrollable).first,
    );
    expect(
      find.text('No books found. Try a different search or genre.'),
      findsOneWidget,
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('detail and information screens fit a phone', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
    final state = AppState();
    addTearDown(state.dispose);

    for (final screen in [
      BookDetailScreen(book: StaticData.allBooks.first),
      const ContactUsScreen(),
      const PrivacyPolicyScreen(),
    ]) {
      await tester.pumpWidget(
        AppStateScope(
          appState: state,
          child: MaterialApp(theme: AppTheme.lightTheme, home: screen),
        ),
      );
      await tester.pumpAndSettle();
      expect(tester.takeException(), isNull, reason: '$screen');
    }
  });

  testWidgets('new accounts do not display another user\'s liked books', (
    WidgetTester tester,
  ) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const BookStoreApp());
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'language screen');
    await tester.tap(find.text('Continue to Login'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'login screen');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'demo@bookstore.test',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'demo1234',
    );
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();

    final firstRecommended = find.byType(RecommendedCard).first;
    await tester.tap(find.descendant(
      of: firstRecommended,
      matching: find.byIcon(Icons.favorite_border),
    ));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('My Account'));
    await tester.pumpAndSettle();
    expect(find.text('The Great Gatsby'), findsWidgets);
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'registration screen');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'new-reader@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'password',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Confirm Password'),
      'password',
    );
    await tester.ensureVisible(find.text('Continue to Profile Setup'));
    await tester.tap(find.text('Continue to Profile Setup'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'profile screen');
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Full Name'),
      'New Reader',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Phone Number'),
      '123456789',
    );
    await tester.ensureVisible(find.text('Save & Continue'));
    await tester.tap(find.text('Save & Continue'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'welcome screen');
    await tester.tap(find.text('Enter Book Store'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('My Account'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull, reason: 'new account screen');

    expect(find.text('New Reader'), findsWidgets);
    expect(find.text('No liked books yet'), findsOneWidget);
    expect(find.text('The Great Gatsby'), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    expect(find.text('Please enter your email'), findsOneWidget);
    expect(find.text('Please enter your password'), findsOneWidget);
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'new-reader@example.com',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'password',
    );
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('My Account'));
    await tester.pumpAndSettle();
    expect(find.text('new-reader@example.com'), findsWidgets);
    expect(find.text('No liked books yet'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Sign out'));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Email Address'),
      'demo@bookstore.test',
    );
    await tester.enterText(
      find.widgetWithText(TextFormField, 'Password'),
      'demo1234',
    );
    await tester.tap(find.text('Sign In'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('My Account'));
    await tester.pumpAndSettle();

    expect(find.text('demo@bookstore.test'), findsWidgets);
    expect(find.text('The Great Gatsby'), findsWidgets);
  });
}
