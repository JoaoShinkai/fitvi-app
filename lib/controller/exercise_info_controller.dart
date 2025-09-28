import 'package:fitvi_app/ErrorsHandler/ErrorsHandler.dart';
import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/model/exercise_model.dart';
import 'package:fitvi_app/model/training_session_exercise.dart';
import 'package:fitvi_app/repository/i_exercise_repository.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class ExerciseInfoController extends GetxController {
  final IExerciseRepository _exerciseRepository;

  ExerciseInfoController(this._exerciseRepository);

  RxString id_exercise = ''.obs;

  RxBool isLoading = false.obs;
  RxBool isVideoInitialized = false.obs;
  Rxn<ExerciseModel> exercise = Rxn(null);
  Rxn<TrainingSessionExercise> trainingSessionExercise = Rxn(null);

  Rxn<VideoPlayerController> videoController = Rxn<VideoPlayerController>();

  // late Future<void> initializeVideoPlayerFuture;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();

    trainingSessionExercise.value = Get.arguments['exercise'] ?? null;
  }

  @override
  void onClose() {
    videoController.value?.dispose();
    super.onClose();
  }

  void loadExercise(String exercise_id) async {
    try {
      isLoading.value = true;

      final result = await _exerciseRepository.find(exercise_id);

      if (result.video != null) {
        videoController.value = VideoPlayerController.networkUrl(
          Uri.parse(
              '${Constants.url_video}/exercises/${result.video}'), // Substitua pela URL real do vídeo
        );

        videoController.value!.initialize().then((_) {
          // Se quiser começar a reproduzir automaticamente
          videoController.value!.play();
          videoController.value!.setLooping(true);
          isVideoInitialized.value = true;
        });
      }

      exercise.value = result;
    } catch (err) {
      ErrorHandler.handleError(err, Get.context);
    } finally {
      isLoading.value = false;
    }
  }
}
