import '../../domain/entities/short_link.dart';

class ShortLinkModel {
  final String alias;
  final String originalUrl;
  final String shortUrl;

  ShortLinkModel({
    required this.alias,
    required this.originalUrl,
    required this.shortUrl,
  });

  factory ShortLinkModel.fromJson(Map<String, dynamic> json) {
    return ShortLinkModel(
      alias: json['alias'],
      originalUrl: json['_links']['self'],
      shortUrl: json['_links']['short'],
    );
  }


  ShortLink toEntity() {
    return ShortLink(
      originalUrl: originalUrl,
      shortUrl: shortUrl,
    );
  }
}
