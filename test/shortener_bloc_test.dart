import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:shorten_links/feature/domain/entities/short_link.dart';
import 'package:shorten_links/feature/domain/use_case/shorten_link.dart';
import 'package:shorten_links/feature/presentation/bloc/shortener_bloc.dart';



class MockShortenLink extends Mock implements ShortenLink {}

void main() {
  late MockShortenLink useCase;
  late ShortenerBloc bloc;

  setUp(() {
    useCase = MockShortenLink();
    bloc = ShortenerBloc(useCase);
  });

  tearDown(() {
    bloc.dispose();
  });

  test('deve adicionar um novo link na lista quando shortenPressed for chamado',
          () async {

        const url = 'https://google.com';

        final result = ShortLink(
          originalUrl: url,
          shortUrl: 'short.ly/abc',
        );

        when(() => useCase(url)).thenAnswer((_) async => result);

        await bloc.shortenPressed(url);

        final list = await bloc.outLinks.first;

        expect(list.length, 1);
        expect(list.first.shortUrl, 'short.ly/abc');
      });

  test('deve emitir true e depois false no loading', () async {
    const url = 'https://google.com';

    final result = ShortLink(
      originalUrl: url,
      shortUrl: 'short.ly/abc',
    );

    when(() => useCase(url)).thenAnswer((_) async => result);

    final future = expectLater(
      bloc.outState,
      emitsInOrder([
        false, // seed
        true,
        false,
      ]),
    );

    await bloc.shortenPressed(url);

    await future;
  });

}




