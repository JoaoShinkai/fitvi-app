import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/controller/start_training_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class StartTrainingPage extends GetWidget<StartTrainingController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          "Iniciar treino",
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.w500,
          ),
        ),
        centerTitle: true,
      ),
      body: Obx(
        () {
          return Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: controller.training.value != null
                        ? ListView.builder(
                            itemCount: controller
                                    .training
                                    .value
                                    ?.next_training_session
                                    ?.exercises
                                    ?.length ??
                                0,
                            itemBuilder: (context, index) {
                              final exercise = controller.training.value
                                  ?.next_training_session?.exercises?[index];

                              return Dismissible(
                                key: ValueKey(exercise?.id),
                                confirmDismiss: (direction) {
                                  if (direction ==
                                      DismissDirection.endToStart) {
                                    controller.finishExercise(index);
                                    return Future.value(false);
                                  }
                                  return Future.value(false);
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(16),
                                  child: Row(
                                    children: [
                                      Container(
                                        width: 60,
                                        height: 60,
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                        ),
                                        child: exercise?.exercise?.image != null
                                            ? Image.network(
                                                '${Constants.url_image}/exercises/${exercise?.exercise?.image}',
                                                errorBuilder: (BuildContext
                                                        context,
                                                    Object error,
                                                    StackTrace? stackTrace) {
                                                  return Image.asset(
                                                      'images/produto-sem-imagem.jpg');
                                                },
                                              )
                                            : Image.asset(
                                                'images/produto-sem-imagem.jpg'),
                                      ),
                                      const SizedBox(width: 10),
                                      Expanded(
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              "${exercise?.exercise?.name}",
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w500,
                                              ),
                                            ),
                                            Text(
                                              "${exercise?.series} Séries / ${exercise?.repetitions} Rep",
                                              style: const TextStyle(
                                                color: Colors.grey,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 10),
                                      if (exercise?.isFinished == true) ...[
                                        const Icon(
                                          Icons.check_circle,
                                          color: Colors.green,
                                        ),
                                      ],
                                      IconButton(
                                        onPressed: () => Get.toNamed(
                                            '/exercise-info',
                                            arguments: {
                                              "exercise": exercise,
                                            }),
                                        icon: Icon(
                                          Icons.info_outline,
                                          color: Colors.blue.shade700,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          )
                        : const Text("Carregando"),
                  ),
                ],
              ),
              Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 36,
                          vertical: 18,
                        ),
                        backgroundColor: const Color(0xFF1abc9c),
                      ),
                      onPressed: () {},
                      child: const Text(
                        "Finalizar treino",
                        style: TextStyle(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
