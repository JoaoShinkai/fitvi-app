import 'package:fitvi_app/components/NavigationBar/navigation_bar_component.dart';
import 'package:fitvi_app/components/TrainingItem/training_item_component.dart';
import 'package:fitvi_app/controller/trainings_controller.dart';
import 'package:fitvi_app/model/training_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class TrainingsPage extends GetView<TrainingsController> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFF1abc9c),
        title: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              "Fitvi",
              style: TextStyle(
                color: Colors.white,
              ),
            ),
            ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Image.network('https://thispersondoesnotexist.com/'),
              ),
            ),
          ],
        ),
      ),
      body: Obx(
        () {
          return Stack(
            children: [
              Column(
                children: [
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () => controller.loadTrainings(),
                      child: ListView(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(16),
                            height: 120,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1abc9c),
                              borderRadius: BorderRadius.vertical(
                                bottom: Radius.circular(20),
                              ),
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                const Text(
                                  "Olá",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 22,
                                    fontWeight: FontWeight.w200,
                                  ),
                                ),
                                Text(
                                  "${controller.user.value?.name}",
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                )
                              ],
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 8.0,
                              left: 8.0,
                              right: 8.0,
                              bottom: 70,
                            ),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.stretch,
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(14),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      const Text(
                                        "Meus treinos",
                                        style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 24),
                                      ),
                                      FloatingActionButton(
                                        backgroundColor:
                                            const Color(0xFF1abc9c),
                                        onPressed: () =>
                                            Get.toNamed('/new-training'),
                                        child: const Icon(
                                          Icons.add,
                                          color: Colors.white,
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                for (TrainingModel training
                                    in controller.trainings) ...[
                                  TrainingItemComponent(training: training),
                                  const SizedBox(height: 10),
                                ]
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
              const Positioned(
                bottom: 10,
                left: 0,
                right: 0,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    NavigationBarComponent(),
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
