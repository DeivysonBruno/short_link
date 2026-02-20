import 'package:flutter/material.dart';
import 'package:modal_progress_hud_nsn/modal_progress_hud_nsn.dart';
import 'package:shorten_links/feature/domain/entities/short_link.dart';
import 'package:shorten_links/feature/presentation/bloc/shortener_bloc.dart';


class ShortenerPage extends StatefulWidget {

  final ShortenerBloc bloc;

   const ShortenerPage({super.key, required this.bloc});

  @override
  State<ShortenerPage> createState() => _ShortenerPageState();
}

class _ShortenerPageState extends State<ShortenerPage> {

  late ShortenerBloc _bloc;
  final TextEditingController _tfController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    _bloc = widget.bloc;
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF1F1F1),
                        borderRadius: BorderRadius.circular(22),
                      ),
                      child:  Form(
                        key: _formKey,
                        child: TextFormField(
                          onEditingComplete: _submit,
                          controller: _tfController,
                          decoration: InputDecoration(
                            hintText: 'https://example.com',
                            border: InputBorder.none,
                          ),
                          validator: _bloc.validateText,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  SizedBox(
                    height: 44,
                    width: 44,
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        shape: const CircleBorder(),
                        padding: EdgeInsets.zero,
                      ),
                      onPressed: _submit,
                      child: const Icon(Icons.arrow_forward),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 24),

              const Text(
                'Recently shortened URLs',
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 12),

              Expanded(
                child: StreamBuilder<bool>(
                  initialData: false,
                  stream: _bloc.outState,
                  builder: (context, state) {
                    return StreamBuilder<List<ShortLink>>(
                      stream: _bloc.outLinks,
                      builder: (context, asyncSnapshot) {

                        if(asyncSnapshot.hasData){
                          return ModalProgressHUD(
                            inAsyncCall: state.data!,
                            opacity: 0.3,
                            color: Colors.black,
                            progressIndicator: CircularProgressIndicator(
                              valueColor: AlwaysStoppedAnimation(Colors.blue),
                            ),
                             child: ListView.separated(
                              itemCount: asyncSnapshot.data!.length,
                              separatorBuilder: (_, __) => const Divider(height: 1),
                              itemBuilder: (context, index) {
                                return  _ShortenedItem(asyncSnapshot.data![index],state.data!);
                              },
                                                           ),
                           );
                        }
                        if(asyncSnapshot.hasError){

                          Center(
                            child: Text(asyncSnapshot.error.toString()),
                          );
                        }
                        return Container();
                      }
                    );
                  }
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }


  _submit()async{
    if(_formKey.currentState!.validate()){
      await _bloc.shortenPressed(_tfController.text);
      _tfController.clear();
    }
  }

}


class _ShortenedItem extends StatelessWidget {
 final  ShortLink item ;
 final  bool loadingStatus;
   const _ShortenedItem(this.item,this.loadingStatus);


  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children:  [
          Text(
            item.originalUrl,
            style: TextStyle(
              fontSize: 13,
              color: Colors.black54,
            ),
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          SizedBox(height: 6),
          Text(
            item.shortUrl,
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}