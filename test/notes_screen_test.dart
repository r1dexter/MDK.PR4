import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:layout_practice/screens/notes/notes_screen.dart';

void main() {
  testWidgets('notes can be viewed, edited, marked, restored, and deleted', (
    tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(home: NotesScreen()),
    );

    const originalContent =
        'This is a longer note that is truncated in the list but visible in full '
        'when the note is opened for viewing.';
    await tester.enterText(find.byType(TextField).first, originalContent);
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();
    expect(find.text(originalContent), findsOneWidget);

    await tester.ensureVisible(find.byType(Card));
    await tester.tap(find.byType(Card));
    await tester.pump(const Duration(milliseconds: 400));
    await tester.pumpAndSettle();
    expect(find.text('Заметка'), findsOneWidget);
    expect(find.text(originalContent), findsNWidgets(2));
    await tester.tap(find.text('Закрыть'));
    await tester.pumpAndSettle();

    await tester.longPress(find.byType(Card));
    await tester.pumpAndSettle();
    await tester.enterText(
      find.byType(TextField).last,
      'Обновлённая заметка',
    );
    await tester.tap(find.text('Сохранить').last);
    await tester.pumpAndSettle();
    expect(find.text('Обновлённая заметка'), findsOneWidget);

    await tester.tap(find.byType(Card));
    await tester.pump(const Duration(milliseconds: 50));
    await tester.tap(find.byType(Card));
    await tester.pumpAndSettle();
    expect(find.byIcon(Icons.star), findsOneWidget);

    await tester.drag(
      find.byType(Card),
      const Offset(500, 0),
    );
    await tester.pumpAndSettle();
    expect(find.text('Обновлённая заметка'), findsOneWidget);
    expect(find.text('Восстановлен обычный статус заметки'), findsOneWidget);
    expect(find.byIcon(Icons.star), findsNothing);

    await tester.drag(
      find.byType(Card),
      const Offset(-500, 0),
    );
    await tester.pumpAndSettle();
    expect(find.text('Обновлённая заметка'), findsNothing);
    expect(find.text('Заметка удалена'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('edit and delete buttons update a note', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: NotesScreen()),
    );

    await tester.enterText(find.byType(TextField).first, 'Заметка для кнопок');
    await tester.tap(find.text('Сохранить'));
    await tester.pumpAndSettle();

    await tester.tap(find.byIcon(Icons.edit_outlined));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Отредактировано');
    await tester.tap(find.text('Сохранить').last);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.text('Отредактировано'), findsOneWidget);
    expect(find.text('Заметка обновлена'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.delete_outline).last);
    await tester.pumpAndSettle();
    expect(find.text('Отредактировано'), findsNothing);
    expect(find.text('Заметка удалена'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
