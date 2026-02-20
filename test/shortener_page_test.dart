
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:rxdart/rxdart.dart';
import 'package:shorten_links/feature/domain/entities/short_link.dart';
import 'package:shorten_links/feature/presentation/bloc/shortener_bloc.dart';
import 'package:shorten_links/feature/presentation/page/shortener_page.dart';
import 'package:flutter/material.dart' as test;

class MockShortenerBloc extends Mock implements ShortenerBloc {}

void main() {
  late MockShortenerBloc bloc;

  late BehaviorSubject<bool> loadingController;
  late BehaviorSubject<List<ShortLink>> linksController;

  setUp(() {
    bloc = MockShortenerBloc();

    loadingController = BehaviorSubject.seeded(false);
    linksController = BehaviorSubject.seeded([]);

    when(() => bloc.outState).thenAnswer((_) => loadingController.stream);
    when(() => bloc.outLinks).thenAnswer((_) => linksController.stream);
    when(() => bloc.shortenPressed(any()))
        .thenAnswer((_) async {});
  });

  tearDown(() async {
    await loadingController.close();
    await linksController.close();
  });

  testWidgets('deve exibir link na tela', (tester) async {


    await tester.pumpWidget(
      test.MaterialApp(
        home: ShortenerPage(bloc: bloc),
      ),
    );



    linksController.add([
      ShortLink(
        originalUrl: 'https://google.com',
        shortUrl: 'short.ly/abc',
      ),
    ]);

    await tester.pump();

    expect(find.text('short.ly/abc'), findsOneWidget);
    expect(find.text('https://google.com'), findsOneWidget);
  });
}
