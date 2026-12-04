import 'package:emplake/game/game_difficulty.dart';
import 'package:emplake/game/game_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets(
    'numbers are fixed and operators can be dragged into the equation',
    (tester) async {
      await tester.pumpWidget(
        const MaterialApp(home: GameScreen(difficulty: GameDifficulty.easy)),
      );
      await tester.pumpAndSettle();

      expect(
        find.byKey(const ValueKey('fixed-equation-equals')),
        findsOneWidget,
      );
      expect(
        find.byWidgetPredicate(
          (widget) =>
              widget.key?.toString().contains('equation-number-') ?? false,
        ),
        findsNWidgets(4),
      );
      expect(
        find.byKey(const ValueKey('operator-slot-left-1')),
        findsOneWidget,
      );

      final operator = find.byKey(const ValueKey('draggable-operator-+'));
      final slot = find.byKey(const ValueKey('operator-slot-left-1'));
      await tester.drag(
        operator,
        tester.getCenter(slot) - tester.getCenter(operator),
      );
      await tester.pumpAndSettle();

      expect(find.text('+'), findsNWidgets(2));
      expect(
        find.byKey(const ValueKey('equation-parenthesis-open-left')),
        findsNothing,
      );
      expect(
        find.byKey(const ValueKey('equation-parenthesis-close-left')),
        findsNothing,
      );

      final verifyButton = find.byKey(const ValueKey('verify-equation-button'));
      await tester.tap(verifyButton);
      await tester.pump();

      final button = tester.widget<FilledButton>(verifyButton);
      expect(button.onPressed, isNull);
      final resultColor = button.style!.backgroundColor!.resolve({
        WidgetState.disabled,
      });
      final isCorrect = find.byIcon(Icons.check_circle).evaluate().isNotEmpty;
      expect(
        resultColor,
        isCorrect
            ? Colors.green
            : Theme.of(tester.element(verifyButton)).colorScheme.error,
      );

      await tester.tap(find.byIcon(Icons.help_outline_rounded));
      await tester.pumpAndSettle();
      expect(find.text('Como jogar'), findsOneWidget);
    },
  );
}
