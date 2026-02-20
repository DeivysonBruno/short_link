
import 'package:dio/dio.dart';

import '../model/shortener_model.dart';



class ShortenDataSource{


  Future<ShortLinkModel> shorten(String url) async {
    Dio dio = Dio();

    final response = await dio.post(
      'https://url-shortener-server.onrender.com/api/alias',
      data: {
        'url': url,
      },
    );

    return ShortLinkModel.fromJson(response.data);
  }
}

