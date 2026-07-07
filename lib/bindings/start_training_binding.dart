import 'package:fitvi_app/controller/repository/historic_training_session_repository.dart';
import 'package:fitvi_app/controller/start_training_controller.dart';
import 'package:fitvi_app/repository/i_historic_training_session_repository.dart';
import 'package:get/get.dart';

class StartTrainingBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<IHistoricTrainingSessionRepository>(
        () => HistoricTrainingSessionRepository());

    Get.lazyPut<StartTrainingController>(
      () => StartTrainingController(
          Get.find<IHistoricTrainingSessionRepository>()),
    );
  }
}
