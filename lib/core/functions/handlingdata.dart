import 'package:hos/data/services/crud.dart';

dynamic handling(dynamic response) {
  if (response is Statusrequest) {
    return response;
  } else {
    return Statusrequest.success;
  }
}
