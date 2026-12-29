import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:little_explorer/games/feed_friends/feed_friends_screen.dart';

void main() {
  testWidgets('feed gives forgiving visual feedback', (tester) async {
    await tester.pumpWidget(const MaterialApp(home: FeedFriendsScreen()));
    await tester.tap(find.text('Cà rốt'));
    await tester.pump();
    expect(find.text('Đúng rồi, giỏi lắm!'), findsOneWidget);
  });
}
