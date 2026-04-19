import 'package:Silaaty/LinkApi.dart';
import 'package:Silaaty/core/class/Crud.dart';

class Sallerdata {
  Crud crud;
  Sallerdata(this.crud);

  addSaler(Map data) async {
    var response = await crud.postData(Applink.addSaler, data);
    return response.fold((l) => l, (r) => r);
  }

  editSaler(Map data) async {
    var response = await crud.postData(Applink.editSaler, data);
    return response.fold((l) => l, (r) => r);
  }


  deleteSaler(Map data) async {
    var response = await crud.postData(Applink.deleteSaler, data);
    return response.fold((l) => l, (r) => r);
  }

}
