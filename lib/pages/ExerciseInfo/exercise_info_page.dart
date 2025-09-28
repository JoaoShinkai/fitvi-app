import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/controller/exercise_info_controller.dart';
import 'package:fitvi_app/utils/utils.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class ExerciseInfoPage extends GetView<ExerciseInfoController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Informações do exercício",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            children: [
              Obx(() {
                return controller.isLoading.value
                    ? const CircularProgressIndicator()
                    : controller.trainingSessionExercise.value != null
                        ? Column(
                            children: [
                              controller.trainingSessionExercise.value?.exercise
                                          ?.image !=
                                      null
                                  ? Image.network(
                                      '${Constants.url_image}/exercises/${controller.trainingSessionExercise.value?.exercise?.image}',
                                      errorBuilder: (BuildContext context,
                                          Object error,
                                          StackTrace? stackTrace) {
                                        return Image.asset(
                                            'images/produto-sem-imagem.jpg');
                                      },
                                    )
                                  : Image.asset(
                                      'images/produto-sem-imagem.jpg'),
                              if (controller.videoController.value != null &&
                                  controller.isVideoInitialized.value)
                                AspectRatio(
                                  aspectRatio: controller
                                      .videoController.value!.value.aspectRatio,
                                  child: VideoPlayer(
                                      controller.videoController.value!),
                                ),
                              // ConstrainedBox(
                              //   constraints: BoxConstraints(
                              //       maxWidth:
                              //           MediaQuery.sizeOf(context).width - 20,
                              //       maxHeight: 250),
                              //   child: CarouselView(itemExtent: 350, children: [
                              //     Image.asset('images/produto-sem-imagem.jpg'),
                              //     Image.asset('images/produto-sem-imagem.jpg'),
                              //   ]),
                              // ),
                              const SizedBox(height: 20),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  Padding(
                                    padding:
                                        const EdgeInsets.symmetric(vertical: 8),
                                    child: Text(
                                      "${controller.trainingSessionExercise.value?.exercise?.name}",
                                      style: const TextStyle(
                                        fontSize: 26,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () {},
                                    icon: const Icon(Icons.live_tv_rounded),
                                  )
                                ],
                              ),
                              Row(
                                children: [
                                  Flexible(
                                    child: Text(
                                      "${controller.trainingSessionExercise.value?.exercise?.description}",
                                      softWrap: true,
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 40),
                              Row(
                                children: [
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(18),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Column(
                                        children: [
                                          const Icon(Icons.equalizer),
                                          Text(
                                            "${controller.trainingSessionExercise.value?.series}",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 22,
                                            ),
                                          ),
                                          const Text(
                                            "Séries",
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                  const SizedBox(
                                    width: 10,
                                  ),
                                  Expanded(
                                    child: Container(
                                      padding: const EdgeInsets.all(18),
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                      child: Column(
                                        children: [
                                          const Icon(
                                              Icons.track_changes_outlined),
                                          Text(
                                            "${controller.trainingSessionExercise.value?.repetitions}",
                                            style: const TextStyle(
                                              fontWeight: FontWeight.bold,
                                              fontSize: 22,
                                            ),
                                          ),
                                          const Text(
                                            "Repetições",
                                            style: TextStyle(
                                              color: Colors.grey,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 10),
                              Utils.returnNumberValueOrZero(controller
                                          .trainingSessionExercise
                                          .value
                                          ?.exercise
                                          ?.categories
                                          ?.length) >
                                      0
                                  ? Row(
                                      children: [
                                        Expanded(
                                          child: Container(
                                            padding: const EdgeInsets.all(18),
                                            decoration: BoxDecoration(
                                              color: Colors.white,
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                            ),
                                            child: Column(
                                              children: [
                                                Icon(Icons.person_outlined),
                                                Text(
                                                  "${controller.trainingSessionExercise.value?.exercise?.categories?.length}",
                                                  style: const TextStyle(
                                                    fontWeight: FontWeight.bold,
                                                    fontSize: 22,
                                                  ),
                                                ),
                                                const Text(
                                                  "Músculos",
                                                  style: TextStyle(
                                                    color: Colors.grey,
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                        const SizedBox(
                                          width: 10,
                                        ),
                                        const Expanded(
                                          child: SizedBox(),
                                        ),
                                      ],
                                    )
                                  : SizedBox(),
                            ],
                          )
                        : Text("Err");
              })
            ],
          ),
        ),
      ),
    );
  }
}
