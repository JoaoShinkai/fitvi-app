import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/model/training_session_exercise.dart';
import 'package:flutter/material.dart';

const _primary = Color(0xFF1abc9c);

class ExerciseItem extends StatelessWidget {
  final TrainingSessionExercise trainingSessionExercise;
  final VoidCallback? onRemove;

  const ExerciseItem({
    super.key,
    required this.trainingSessionExercise,
    this.onRemove,
  });

  @override
  Widget build(BuildContext context) {
    final exercise = trainingSessionExercise.exercise;
    final hasImage = exercise?.image != null;

    Widget thumbnail = hasImage
        ? ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Image.network(
              '${Constants.url_image}/exercises/${exercise!.image}',
              width: 52,
              height: 52,
              fit: BoxFit.cover,
              errorBuilder: (_, __, ___) => _iconFallback(),
            ),
          )
        : _iconFallback();

    final card = Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          thumbnail,
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  exercise?.name ?? '',
                  style: const TextStyle(
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  '${trainingSessionExercise.series} séries · ${trainingSessionExercise.repetitions} rep',
                  style: TextStyle(color: Colors.grey.shade500, fontSize: 13),
                ),
              ],
            ),
          ),
          if (onRemove != null)
            Icon(Icons.swipe_left_rounded,
                size: 16, color: Colors.grey.shade400),
        ],
      ),
    );

    if (onRemove == null) return card;

    return Dismissible(
      key: ValueKey(trainingSessionExercise.id.toString() +
          (exercise?.name ?? '') +
          (trainingSessionExercise.series?.toString() ?? '')),
      direction: DismissDirection.endToStart,
      onDismissed: (_) => onRemove!(),
      background: Container(
        alignment: Alignment.centerRight,
        padding: const EdgeInsets.only(right: 20),
        decoration: BoxDecoration(
          color: Colors.red.shade400,
          borderRadius: BorderRadius.circular(14),
        ),
        child: const Icon(Icons.delete_outline, color: Colors.white, size: 26),
      ),
      child: card,
    );
  }

  Widget _iconFallback() {
    return Container(
      width: 52,
      height: 52,
      decoration: BoxDecoration(
        color: _primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(10),
      ),
      child: const Icon(Icons.fitness_center, color: _primary, size: 24),
    );
  }
}
