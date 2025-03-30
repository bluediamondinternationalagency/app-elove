import 'package:e_love_lounge/utils/dartz.x.dart';

import '../../../../data/model/material-point-response.dart';
import '../../../../utils/app_logger.dart';
import '../../../base.vm.dart';

class MaterialPointViewModel extends BaseViewModel {

  List<MaterialPointResponse> materials = [];

  init()async{
    getLocalMaterialPoints();
    getMaterialPoints();
  }

  getLocalMaterialPoints()async{
    var res = await repository.getLocalMaterialPoints();
    if(res!=null){
      materials = res;
    }
    notifyListeners();
  }

  getMaterialPoints()async{
    startLoader();
    try{
      var res = await repository.getMaterialPoints();
      if(res.isRight()){
        materials = res.asRight();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopLoader();
    }
  }

}