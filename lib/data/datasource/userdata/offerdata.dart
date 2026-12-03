import 'package:hos/data/services/crud.dart';
import 'package:hos/core/conistant/link_api.dart';

class Offerdata {
  Crud crud;
  Offerdata(this.crud);

Future  getdata() async {
    var response = await crud.getrequset(LinkApi.offer);
    return response.fold((l) => l, (r) => r);
  }
}
