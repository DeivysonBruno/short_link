import 'package:flutter/material.dart';

import 'feature/data/data_source/shortener_data_source.dart';
import 'feature/data/repository/shortener_repository.dart';
import 'feature/domain/use_case/shorten_link.dart';
import 'feature/presentation/bloc/shortener_bloc.dart';
import 'feature/presentation/page/shortener_page.dart';

void main() {

  final remote = ShortenDataSource();
  final repository = ShortenerRepository(remote);
  final usecase = ShortenLink(repository);
  runApp( MyApp(usecase));
}

class MyApp extends StatelessWidget {
  final ShortenLink useCase;

   const MyApp( this.useCase,{super.key,});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.blueAccent),
      ),
      home: ShortenerPage(bloc: ShortenerBloc(useCase),),
    );
  }
}
