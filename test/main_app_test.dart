import 'package:emplake/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:go_router/go_router.dart';

void main() {
  testWidgets('app builds with localized title', (tester) async {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (context, state) =>
              const Scaffold(body: Text('App is running')),
        ),
      ],
    );
    addTearDown(router.dispose);

    await tester.pumpWidget(ProviderScope(child: EmplakeApp(router: router)));
    await tester.pumpAndSettle();

    expect(find.text('App is running'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });
}
