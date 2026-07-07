import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/controller/add_exercise_controller.dart';
import 'package:fitvi_app/controller/repository/category_repository.dart';
import 'package:fitvi_app/model/exercise_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _primary = Color(0xFF1abc9c);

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
    return Scaffold(
      backgroundColor: const Color(0xFFF4FAF8),
      body: SafeArea(
        child: Obx(() {
          if (controller.categories.isEmpty) {
            return const Center(child: CircularProgressIndicator(color: _primary));
          }

          final categories = controller.categories;
          final selectedIndex = controller.selectedCategoryIndex.value;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 8),
                child: Row(
                  children: [
                    GestureDetector(
                      onTap: () => Navigator.of(context).pop(),
                      child: const Icon(Icons.arrow_back_ios_new_rounded,
                          size: 20),
                    ),
                    const SizedBox(width: 12),
                    const Text(
                      'Adicionar exercício',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),

              // Chips de categoria
              SizedBox(
                height: 48,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  itemCount: categories.length,
                  separatorBuilder: (_, __) => const SizedBox(width: 8),
                  itemBuilder: (_, i) {
                    final isActive = selectedIndex == i;
                    return GestureDetector(
                      onTap: () => controller.selectedCategoryIndex.value = i,
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        padding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 10),
                        decoration: BoxDecoration(
                          color: isActive ? _primary : Colors.white,
                          borderRadius: BorderRadius.circular(24),
                          border: Border.all(
                            color: isActive ? _primary : Colors.grey.shade300,
                          ),
                        ),
                        child: Text(
                          categories[i].name ?? '',
                          style: TextStyle(
                            color: isActive ? Colors.white : Colors.grey.shade700,
                            fontWeight: isActive
                                ? FontWeight.w600
                                : FontWeight.normal,
                            fontSize: 14,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),

              const SizedBox(height: 12),

              // Lista de exercícios da categoria selecionada
              Expanded(
                child: Builder(builder: (_) {
                  final exercises =
                      categories[selectedIndex].exercises ?? [];
                  return ListView.separated(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    itemCount: exercises.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 10),
                    itemBuilder: (ctx, index) {
                      final exercise = exercises[index];
                      final hasImage = exercise.image != null;
                      return GestureDetector(
                        onTap: () => showModalBottomSheet(
                          context: ctx,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius:
                                BorderRadius.vertical(top: Radius.circular(20)),
                          ),
                          builder: (_) =>
                              selectExerciseBottomSheet(exercise),
                        ),
                        child: Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Row(
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10),
                                child: hasImage
                                    ? Image.network(
                                        '${Constants.url_image}/exercises/${exercise.image}',
                                        width: 64,
                                        height: 64,
                                        fit: BoxFit.cover,
                                        errorBuilder: (_, __, ___) =>
                                            _imageFallback(),
                                      )
                                    : _imageFallback(),
                              ),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Text(
                                  exercise.name ?? '',
                                  style: const TextStyle(
                                    fontSize: 15,
                                    fontWeight: FontWeight.w500,
                                  ),
                                ),
                              ),
                              const Icon(Icons.add_circle_outline_rounded,
                                  color: _primary, size: 24),
                            ],
                          ),
                        ),
                      );
                    },
                  );
                }),
              ),

              const SizedBox(height: 16),
            ],
          );
        }),
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      width: 64,
      height: 64,
      decoration: BoxDecoration(
        color: _primary.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.fitness_center, color: _primary, size: 28),
    );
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
              Obx(() => _NumberPicker(
                    count: controller.maxSeriesQuantity,
                    selectedValue: controller.selectedSeriesQuantity.value,
                    onSelect: (v) => controller.selectedSeriesQuantity.value = v,
                  )),
              const SizedBox(height: 18),
              const Text(
                "Quantidade de repetições",
                style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Obx(() => _NumberPicker(
                    count: controller.maxRepQuantity,
                    selectedValue: controller.selectedRepQuantity.value,
                    onSelect: (v) => controller.selectedRepQuantity.value = v,
                  )),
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
                decoration: const InputDecoration(
                  fillColor: Color(0xFFF1F4FF),
                  filled: true,
                  hintText: "Observação",
                  border: OutlineInputBorder(),
                  enabledBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFFF1F4FF)),
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderSide: BorderSide(color: Color(0xFF1abc9c)),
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

class _NumberPicker extends StatelessWidget {
  final int count;
  final int selectedValue;
  final ValueChanged<int> onSelect;

  const _NumberPicker({
    required this.count,
    required this.selectedValue,
    required this.onSelect,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 48,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: const EdgeInsets.symmetric(horizontal: 4),
        itemCount: count,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (_, i) {
          final value = i + 1;
          final isSelected = selectedValue == value;
          return GestureDetector(
            onTap: () => onSelect(value),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 150),
              width: 40,
              height: 40,
              decoration: BoxDecoration(
                color: isSelected
                    ? const Color(0xFF1abc9c)
                    : const Color(0xFFF1F4FF),
                borderRadius: BorderRadius.circular(8),
              ),
              child: Center(
                child: Text(
                  '$value',
                  style: TextStyle(
                    color: isSelected ? Colors.white : const Color(0xFF1abc9c),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
