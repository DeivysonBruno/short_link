import 'package:bloc_provider/bloc_provider.dart';
import 'package:rxdart/rxdart.dart';
import '../../domain/entities/short_link.dart';
import '../../domain/use_case/shorten_link.dart';

class ShortenerBloc extends Bloc{


  final ShortenLink shortenLink;

  ShortenerBloc(this.shortenLink);

  final _shortenedLinksController = BehaviorSubject<List<ShortLink>>.seeded([]);
  Stream<List<ShortLink>> get outLinks => _shortenedLinksController.stream;

  final _loadingState = BehaviorSubject<bool>.seeded(false);
  Stream<bool> get outState => _loadingState.stream;

  Future<void> shortenPressed(String url) async {
    if (url.isEmpty) return;
    _loadingState.add(true);

    try {
      final result = await shortenLink(url);
      final current = List<ShortLink>.from(
        _shortenedLinksController.value,
      );
      current.add(result);
      _shortenedLinksController.add(current);
      print("object");
    } catch (e) {
      _shortenedLinksController.sink.addError("Erro em sua solicitação : ${e.toString()}");
    } finally {
      _loadingState.add(false);
    }
  }

  String? validateText(String? text){
    if(text!=null&&text.isEmpty) {
      return "Campo obrigatório";
    }
    return null ;
  }



  @override
  void dispose() {

    _shortenedLinksController.close();
    _loadingState.close();
  }

}
