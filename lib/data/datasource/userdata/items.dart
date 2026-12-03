import 'package:hos/data/services/crud.dart';
import 'package:hos/core/conistant/link_api.dart';

class Itemsdata {
  Crud crud;
  Itemsdata(this.crud);

  // ✳️ أضفنا {int? page} كـ معامل اختياري في نهاية الدالة
Future  postdata(Map<String, dynamic> data, {int? page}) async {
    // إذا تم تمرير رقم الصفحة، نقوم بدمجه في الرابط، وإلا يظل الرابط كما هو
    String url = page != null ? "${LinkApi.items}?page=$page" : LinkApi.items;

    var response = await crud.postrequset(url, data);
    return response.fold((l) => l, (r) => r);
  }
}
