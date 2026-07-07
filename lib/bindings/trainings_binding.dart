import 'package:fitvi_app/controller/repository/historic_training_session_repository.dart';
import 'package:fitvi_app/controller/repository/training_repository.dart';
import 'package:fitvi_app/controller/trainings_controller.dart';
import 'package:fitvi_app/repository/i_historic_training_session_repository.dart';
import 'package:get/get.dart';

class TrainingsBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<TrainingRepository>(() => TrainingRepository());
    Get.lazyPut<IHistoricTrainingSessionRepository>(
        () => HistoricTrainingSessionRepository());

    Get.lazyPut<TrainingsController>(
      () => TrainingsController(
        Get.find<TrainingRepository>(),
        Get.find<IHistoricTrainingSessionRepository>(),
      ),
    );
  }
}
