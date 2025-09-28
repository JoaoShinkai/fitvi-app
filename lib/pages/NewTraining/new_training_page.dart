import 'package:fitvi_app/components/ExerciseItem/exercise_item_component.dart';
import 'package:fitvi_app/controller/new_training_controller.dart';
import 'package:fitvi_app/model/session_model.dart';
import 'package:fitvi_app/pages/AddExercise/add_exercise_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class NewTrainingPage extends GetView<NewTrainingController> {
  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DefaultTabController(
        length: controller.sessions.length,
        child: Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Padding(
                      padding: EdgeInsets.all(18),
                      child: Text(
                        "Monte sua ficha de treino",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 22,
                        ),
                      ),
                    ),
                    IconButton(
                      onPressed: () => controller.addSession(),
                      icon: const Icon(Icons.add),
                    )
                  ],
                ),
                TabBar(
                  isScrollable: true,
                  tabs: [
                    for (SessionModel session in controller.sessions)
                      Tab(
                          icon: const Icon(Icons.fitness_center),
                          text: '${session.name}'),
                  ],
                ),
                Expanded(
                  child: Container(
                    color: const Color.fromARGB(255, 236, 236, 236),
                    child: TabBarView(
                      children: [
                        for (SessionModel session in controller.sessions)
                          Column(
                            children: [
                              Expanded(
                                child: Padding(
                                  padding: const EdgeInsets.all(8.0),
                                  child: ListView.builder(
                                    itemCount: session.exercises?.length,
                                    itemBuilder: (context, index) => Padding(
                                      padding: const EdgeInsets.only(bottom: 8),
                                      child: ExerciseItem(
                                        trainingSessionExercise:
                                            session.exercises![index],
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                              Padding(
                                padding: const EdgeInsets.all(16),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: ElevatedButton(
                                        onPressed: controller
                                                .isCreatingTraining.value
                                            ? null
                                            : () =>
                                                Navigator.of(Get.context!).push(
                                                  MaterialPageRoute(
                                                    builder: (context) {
                                                      return AddExercisePage(
                                                        addExercise: controller
                                                            .addExercise,
                                                        index: session.id,
                                                      );
                                                    },
                                                  ),
                                                ),
                                        style: ElevatedButton.styleFrom(
                                          minimumSize:
                                              const Size.fromHeight(50),
                                          backgroundColor:
                                              const Color(0xFF1abc9c),
                                        ),
                                        child: const Text(
                                          "Adicionar exercício",
                                          style: TextStyle(
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ),
                                    const SizedBox(width: 10),
                                    IconButton(
                                      padding: const EdgeInsets.all(12),
                                      style: TextButton.styleFrom(
                                        backgroundColor:
                                            const Color(0xFF1abc9c),
                                      ),
                                      onPressed: controller
                                              .isCreatingTraining.value
                                          ? null
                                          : () => controller.createTraining(),
                                      icon: controller.isCreatingTraining.value
                                          ? const SizedBox(
                                              width: 20,
                                              height: 20,
                                              child: CircularProgressIndicator(
                                                color: Colors.white,
                                                strokeWidth: 2,
                                              ),
                                            )
                                          : const Icon(
                                              Icons.arrow_forward,
                                              color: Colors.white,
                                            ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
