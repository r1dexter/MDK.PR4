import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:layout_practice/main.dart';

void main() {
  testWidgets('home exposes the four Figma screens in two tabs',
      (tester) async {
    await tester.pumpWidget(const LayoutPracticeApp());

    expect(find.text('Легкие макеты'), findsOneWidget);
    expect(find.text('Сложные макеты'), findsOneWidget);
    expect(find.text('medinow'), findsOneWidget);
    expect(find.text('Mind Deep Relax'), findsOneWidget);
    expect(find.text('Мои заметки'), findsNothing);

    await tester.tap(find.text('Сложные макеты'));
    await tester.pumpAndSettle();

    expect(find.text('My Weekly Tasks'), findsOneWidget);
    expect(find.text('Meditate'), findsOneWidget);
    expect(find.text('Каталог'), findsNothing);
    expect(tester.takeException(), isNull);
  });

  testWidgets('home opens the separate notes assignment', (tester) async {
    await tester.pumpWidget(const LayoutPracticeApp());

    await tester.tap(find.text('Практическая работа №2: Заметки'));
    await tester.pumpAndSettle();

    expect(find.text('Заметки'), findsOneWidget);
    expect(find.text('Введите текст заметки...'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('medinow sign-in choices respond to taps', (tester) async {
    await tester.pumpWidget(const LayoutPracticeApp());

    await tester.tap(find.text('Легкие макеты'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('medinow'));
    await tester.pumpAndSettle();

    expect(find.text('Meditate With Us!'), findsOneWidget);
    expect(find.text('Sign in with Apple'), findsOneWidget);
    expect(find.text('Continue with Email or Phone'), findsOneWidget);
    await tester.tap(find.text('Sign in with Apple'));
    await tester.pumpAndSettle();
    expect(find.text('Sign in with Apple'), findsWidgets);
    expect(tester.takeException(), isNull);
  });

  testWidgets('Figma meditation and task screens render without overflow', (
    tester,
  ) async {
    await tester.pumpWidget(const LayoutPracticeApp());

    await tester.tap(find.text('Сложные макеты'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Weekly Tasks'));
    await tester.pumpAndSettle();

    expect(find.text('Dan Smith'), findsOneWidget);
    expect(find.text('Create a Landing Page'), findsOneWidget);
    expect(find.text('Develop a Website'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Meditate'));
    await tester.pumpAndSettle();

    expect(find.text('A Song of Moon'), findsOneWidget);
    expect(find.text('The Sleep Hour'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('complex screens fit a narrow phone viewport', (tester) async {
    tester.view.physicalSize = const Size(320, 640);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    await tester.pumpWidget(const LayoutPracticeApp());
    await tester.tap(find.text('Легкие макеты'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('medinow'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Mind Deep Relax'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Сложные макеты'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('My Weekly Tasks'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('Meditate'));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });
}
