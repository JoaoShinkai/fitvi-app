import 'package:fitvi_app/ErrorsHandler/ErrorsHandler.dart';
import 'package:fitvi_app/controller/login_controller.dart';
import 'package:fitvi_app/model/training_model.dart';
import 'package:fitvi_app/model/user_model.dart';
import 'package:fitvi_app/repository/i_training_repository.dart';
import 'package:get/get.dart';

class TrainingsController extends GetxController {
  final ITrainingRepository _trainingRepository;

  TrainingsController(this._trainingRepository);

  Rx<UserModel?> user = Rx<UserModel?>(null);
  RxList<TrainingModel> trainings = RxList([]);

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
    loadData();
    loadTrainings();
  }

  void loadData() async {
    final userSecureStorage = UserSecureStorage();

    user.value = await userSecureStorage.getUser();
  }

  Future<void> loadTrainings() async {
    try {
      final result = await _trainingRepository.list();

      trainings.value = result;
    } catch (err) {
      ErrorHandler.handleError(err, Get.context);
      print(err);
    }
  }
}
