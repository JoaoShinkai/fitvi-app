import 'package:fitvi_app/model/training_model.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:getwidget/components/progress_bar/gf_progress_bar.dart';

class TrainingItemComponent extends StatelessWidget {
  final TrainingModel training;

  TrainingItemComponent({
    super.key,
    required this.training,
  });

  var treinos = {
    0: 'A',
    1: 'B',
    2: 'C',
    3: 'D',
    4: 'E',
  };

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => Get.toNamed(
        '/start-training',
        parameters: {"training_id": "${training.id}"},
      ),
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              "Próximo treino",
              style: TextStyle(
                color: Colors.grey.shade400,
                fontSize: 12,
              ),
            ),
            const SizedBox(height: 6),
            Row(
              children: [
                for (int index = 0;
                    index < (training.training_sessions ?? []).length;
                    index++) ...[
                  Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: training.next_training_session?.id ==
                              training.training_sessions?[index].id
                          ? const Color(0xFF1abc9c)
                          : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Center(
                      child: Text(
                        treinos[index] ?? '',
                        style: TextStyle(
                          color: training.next_training_session?.id ==
                                  training.training_sessions?[index].id
                              ? Colors.white
                              : const Color(0xFF1abc9c),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 6),
                ]
              ],
            ),
            Column(
              children: [
                const Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Text(
                      "10/130",
                      style: TextStyle(
                        color: Color(0xFF1abc9c),
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 4),
                GFProgressBar(
                  percentage: 0.7,
                  backgroundColor: Colors.grey.shade200,
                  progressBarColor: const Color(0xFF1abc9c),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
