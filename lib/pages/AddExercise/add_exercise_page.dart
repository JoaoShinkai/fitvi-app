import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/controller/add_exercise_controller.dart';
import 'package:fitvi_app/controller/repository/category_repository.dart';
import 'package:fitvi_app/model/category_model.dart';
import 'package:fitvi_app/model/exercise_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

class AddExercisePage extends StatefulWidget {
  final Function(ExerciseModel exercise, int series, int rep, int sessionIndex)
      addExercise;
  final int index;

  const AddExercisePage({
    super.key,
    required this.addExercise,
    required this.index,
  });

  @override
  State<AddExercisePage> createState() => _AddExercisePageState();
}

class _AddExercisePageState extends State<AddExercisePage> {
  late final AddExerciseController controller;

  @override
  void initState() {
    super.initState();
    controller = Get.put(AddExerciseController(CategoryRepository()));
  }

  @override
  void dispose() {
    // TODO: implement dispose
    Get.delete<AddExerciseController>();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DefaultTabController(
        length: controller.categories.length,
        child: Scaffold(
          body: SafeArea(
            child: controller.categories.isNotEmpty
                ? Column(
                    children: [
                      TabBar(
                        tabs: [
                          for (CategoryModel category
                              in controller.categories.value)
                            Tab(
                              // icon: const Icon(Icons.home),
                              text: '${category.name}',
                            ),
                        ],
                      ),
                      Expanded(
                        child: Container(
                          color: const Color.fromARGB(255, 236, 236, 236),
                          child: TabBarView(
                            children: [
                              for (CategoryModel category
                                  in controller.categories)
                                ListView.builder(
                                  itemCount: category.exercises?.length,
                                  itemBuilder:
                                      (BuildContext context, int index) {
                                    return Container(
                                      color: Colors.white,
                                      child: ListTile(
                                        onTap: () {
                                          showModalBottomSheet(
                                            context: context,
                                            isScrollControlled: true,
                                            builder: (BuildContext context) {
                                              return selectExerciseBottomSheet(
                                                category.exercises![index],
                                              );
                                            },
                                          );
                                        },
                                        title: Row(
                                          children: [
                                            Container(
                                              width: 60,
                                              height: 60,
                                              decoration: BoxDecoration(
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                              ),
                                              child: category.exercises?[index]
                                                          .image !=
                                                      null
                                                  ? Image.network(
                                                      '${Constants.url_image}/exercises/${category.exercises?[index].image}',
                                                      errorBuilder:
                                                          (BuildContext context,
                                                              Object error,
                                                              StackTrace?
                                                                  stackTrace) {
                                                        return Image.asset(
                                                            'images/produto-sem-imagem.jpg');
                                                      },
                                                    )
                                                  : Image.asset(
                                                      'images/produto-sem-imagem.jpg'),
                                            ),
                                            const SizedBox(width: 10),
                                            Text(
                                                '${category.exercises?[index].name}')
                                          ],
                                        ),
                                        trailing: const Icon(Icons.touch_app),
                                      ),
                                    );
                                  },
                                )
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : const Text("data"),
          ),
        ),
      );
    });
  }

  Widget selectExerciseBottomSheet(ExerciseModel exercise) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.of(context).viewInsets.bottom, // Move com o teclado
      ),
      child: SingleChildScrollView(
        child: Container(
          padding: const EdgeInsets.all(24),
          // height: 500, // REMOVA isso para permitir altura dinâmica
          color: Colors.white,
          child: Column(
            mainAxisSize: MainAxisSize.min, // Importante para ajustar a altura
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Text(
                "${exercise.name}",
                style: const TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                "${exercise.description}",
                style: TextStyle(
                  fontSize: 14,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 18),
              const Text(
                "Quantidade de séries",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Obx(() {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (int x = 1;
                          x <= controller.maxSeriesQuantity;
                          x++) ...[
                        GestureDetector(
                          onTap: () =>
                              controller.selectedSeriesQuantity.value = x,
                          child: Container(
                            decoration: BoxDecoration(
                              color:
                                  controller.selectedSeriesQuantity.value == x
                                      ? const Color(0xFF1abc9c)
                                      : const Color(0xFFF1F4FF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            width: 40,
                            height: 40,
                            child: Center(
                              child: Text(
                                "$x",
                                style: TextStyle(
                                  color:
                                      controller.selectedSeriesQuantity.value ==
                                              x
                                          ? const Color(0xFFF1F4FF)
                                          : const Color(0xFF1abc9c),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (x != controller.maxSeriesQuantity)
                          const SizedBox(width: 8)
                      ]
                    ],
                  ),
                );
              }),
              const SizedBox(height: 18),
              const Text(
                "Quantidade de repetições",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Obx(() {
                return SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: [
                      for (int x = 1; x <= controller.maxRepQuantity; x++) ...[
                        GestureDetector(
                          onTap: () => controller.selectedRepQuantity.value = x,
                          child: Container(
                            decoration: BoxDecoration(
                              color: controller.selectedRepQuantity.value == x
                                  ? const Color(0xFF1abc9c)
                                  : const Color(0xFFF1F4FF),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            width: 40,
                            height: 40,
                            child: Center(
                              child: Text(
                                "$x",
                                style: TextStyle(
                                  color:
                                      controller.selectedRepQuantity.value == x
                                          ? const Color(0xFFF1F4FF)
                                          : const Color(0xFF1abc9c),
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ),
                        ),
                        if (x != controller.maxRepQuantity)
                          const SizedBox(width: 8)
                      ]
                    ],
                  ),
                );
              }),
              const SizedBox(height: 18),
              const Text(
                "Observação",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: controller.observation,
                decoration: InputDecoration(
                  fillColor: const Color(0xFFF1F4FF),
                  filled: true,
                  hintText: "Observação",
                  border: const OutlineInputBorder(),
                  enabledBorder: const OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Color(0xFFF1F4FF),
                    ), // quando não está focado
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(
                      color: Colors.blue.shade700,
                    ), // quando não está focado
                  ),
                ),
              ),
              const SizedBox(height: 26),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: const Color(0xFF1abc9c),
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                onPressed: () => controller.confirm(
                    exercise, widget.addExercise, widget.index),
                child: const Text(
                  "Confirmar",
                  style: TextStyle(color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
