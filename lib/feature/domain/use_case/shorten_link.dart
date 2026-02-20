import '../../data/repository/shortener_repository.dart';
import '../entities/short_link.dart';

class ShortenLink {
  final ShortenerRepository repository;

  ShortenLink(this.repository);

  Future<ShortLink> call(String url) {
    return repository.shorten(url);
  }
}
