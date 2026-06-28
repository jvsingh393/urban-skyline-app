import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:urban_skyline_realty/main.dart';

void main() {
  testWidgets('App launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const UrbanSkylineApp());
    expect(find.byType(MaterialApp), findsOneWidget);
  });
}
