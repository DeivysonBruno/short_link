import '../../domain/entities/short_link.dart';
import '../data_source/shortener_data_source.dart';


class ShortenerRepository  {
  final ShortenDataSource remoteDataSource;

  ShortenerRepository(this.remoteDataSource);

  Future<ShortLink> shorten(String url) async {
    final model = await remoteDataSource.shorten(url);
    return model.toEntity();
  }
}
