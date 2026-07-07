import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/controller/start_training_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _primary = Color(0xFF1abc9c);

class StartTrainingPage extends GetView<StartTrainingController> {
  const StartTrainingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FAF8),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const _LoadingState();
        }

        final session = controller.historicSession.value;
        if (session == null) {
          return const _LoadingState();
        }

        final exercises = controller.exercises;
        final total = exercises.length;
        final done = controller.doneCount;
        final progress = total > 0 ? done / total : 0.0;

        return Stack(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Header
                Container(
                  decoration: const BoxDecoration(
                    color: _primary,
                    borderRadius:
                        BorderRadius.vertical(bottom: Radius.circular(28)),
                  ),
                  child: SafeArea(
                    bottom: false,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 12, 20, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              GestureDetector(
                                onTap: () => Get.back(),
                                child: Container(
                                  width: 36,
                                  height: 36,
                                  decoration: BoxDecoration(
                                    color:
                                        Colors.white.withValues(alpha: 0.2),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: const Icon(
                                    Icons.arrow_back_ios_new_rounded,
                                    color: Colors.white,
                                    size: 16,
                                  ),
                                ),
                              ),
                              const Expanded(
                                child: Text(
                                  'Iniciar treino',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 36),
                            ],
                          ),
                          const SizedBox(height: 20),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                '$done de $total exercício${total != 1 ? 's' : ''} concluído${done != 1 ? 's' : ''}',
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.9),
                                  fontSize: 13,
                                ),
                              ),
                              Text(
                                '${(progress * 100).toInt()}%',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 13,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          ClipRRect(
                            borderRadius: BorderRadius.circular(8),
                            child: LinearProgressIndicator(
                              value: progress,
                              minHeight: 6,
                              backgroundColor:
                                  Colors.white.withValues(alpha: 0.25),
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Dica de swipe
                if (total > 0 && done == 0)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                    child: Row(
                      children: [
                        Icon(Icons.swipe_left_rounded,
                            size: 16, color: Colors.grey.shade400),
                        const SizedBox(width: 6),
                        Text(
                          'Deslize para a esquerda para concluir',
                          style: TextStyle(
                            color: Colors.grey.shade400,
                            fontSize: 12,
                          ),
                        ),
                      ],
                    ),
                  ),

                // Lista
                Expanded(
                  child: total == 0
                      ? _EmptyExercises()
                      : ListView.separated(
                          padding:
                              const EdgeInsets.fromLTRB(16, 16, 16, 100),
                          itemCount: total,
                          separatorBuilder: (_, __) =>
                              const SizedBox(height: 10),
                          itemBuilder: (context, index) {
                            final item = exercises[index];
                            final tse = item.trainingSessionExercise;
                            final isFinished = item.isFinished;

                            return Dismissible(
                              key: ValueKey('${item.id}_$index'),
                              direction: isFinished
                                  ? DismissDirection.startToEnd
                                  : DismissDirection.endToStart,
                              confirmDismiss: (_) {
                                controller.toggleExercise(index);
                                return Future.value(false);
                              },
                              background: _UndoBg(),
                              secondaryBackground: _SwipeBg(),
                              child: _ExerciseCard(
                                name: tse?.exercise?.name ?? '—',
                                series: tse?.series ?? 0,
                                reps: tse?.repetitions ?? 0,
                                imageUrl: tse?.exercise?.image != null
                                    ? '${Constants.url_image}/exercises/${tse!.exercise!.image}'
                                    : null,
                                isFinished: isFinished,
                                number: index + 1,
                                onInfo: () => Get.toNamed(
                                  '/exercise-info',
                                  arguments: {'exercise': tse},
                                ),
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),

            // Botão finalizar
            Positioned(
              bottom: 16,
              left: 24,
              right: 24,
              child: ElevatedButton(
                onPressed: () {},
                style: ElevatedButton.styleFrom(
                  backgroundColor: done == total && total > 0
                      ? _primary
                      : _primary.withValues(alpha: 0.7),
                  minimumSize: const Size.fromHeight(54),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(28),
                  ),
                  elevation: done == total && total > 0 ? 4 : 0,
                  shadowColor: _primary.withValues(alpha: 0.4),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      done == total && total > 0
                          ? Icons.check_circle_rounded
                          : Icons.flag_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Finalizar treino',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}

// ── Backgrounds ───────────────────────────────────────────────────────────────

class _UndoBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.centerLeft,
      padding: const EdgeInsets.only(left: 20),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.undo_rounded, color: Colors.orange.shade600, size: 22),
          const SizedBox(width: 6),
          Text(
            'Desfazer',
            style: TextStyle(
              color: Colors.orange.shade600,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

class _SwipeBg extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: _primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(16),
      ),
      alignment: Alignment.centerRight,
      padding: const EdgeInsets.only(right: 20),
      child: const Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(Icons.check_rounded, color: _primary, size: 22),
          SizedBox(width: 6),
          Text(
            'Concluido',
            style: TextStyle(
              color: _primary,
              fontWeight: FontWeight.w600,
              fontSize: 14,
            ),
          ),
        ],
      ),
    );
  }
}

// ── Exercise card ─────────────────────────────────────────────────────────────

class _ExerciseCard extends StatelessWidget {
  final String name;
  final int series;
  final int reps;
  final String? imageUrl;
  final bool isFinished;
  final int number;
  final VoidCallback onInfo;

  const _ExerciseCard({
    required this.name,
    required this.series,
    required this.reps,
    required this.isFinished,
    required this.number,
    required this.onInfo,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      decoration: BoxDecoration(
        color: isFinished ? _primary.withValues(alpha: 0.06) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: isFinished
            ? Border.all(color: _primary.withValues(alpha: 0.25), width: 1.5)
            : null,
        boxShadow: isFinished
            ? null
            : [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
      ),
      padding: const EdgeInsets.all(14),
      child: Row(
        children: [
          // Imagem
          Stack(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 64,
                  height: 64,
                  child: imageUrl != null
                      ? Image.network(
                          imageUrl!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, __, ___) => _imageFallback(),
                        )
                      : _imageFallback(),
                ),
              ),
              if (isFinished)
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(12),
                    child: Container(
                      color: _primary.withValues(alpha: 0.55),
                      child: const Icon(Icons.check_rounded,
                          color: Colors.white, size: 28),
                    ),
                  ),
                ),
            ],
          ),
          const SizedBox(width: 14),

          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      width: 20,
                      height: 20,
                      decoration: BoxDecoration(
                        color: isFinished
                            ? _primary
                            : Colors.grey.shade200,
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Center(
                        child: Text(
                          '$number',
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.bold,
                            color: isFinished
                                ? Colors.white
                                : Colors.grey.shade500,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        name,
                        style: TextStyle(
                          fontSize: 15,
                          fontWeight: FontWeight.w600,
                          color: isFinished
                              ? Colors.grey.shade400
                              : const Color(0xFF1A1A1A),
                          decoration: isFinished
                              ? TextDecoration.lineThrough
                              : null,
                          decorationColor: Colors.grey.shade400,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    _Pill(
                      icon: Icons.repeat_rounded,
                      label: '$series série${series != 1 ? 's' : ''}',
                      done: isFinished,
                    ),
                    const SizedBox(width: 6),
                    _Pill(
                      icon: Icons.fitness_center_rounded,
                      label: '$reps rep',
                      done: isFinished,
                    ),
                  ],
                ),
              ],
            ),
          ),

          IconButton(
            onPressed: onInfo,
            icon: Icon(
              Icons.info_outline_rounded,
              color: isFinished ? Colors.grey.shade300 : _primary,
              size: 22,
            ),
          ),
        ],
      ),
    );
  }

  Widget _imageFallback() {
    return Container(
      color: _primary.withValues(alpha: 0.1),
      child: const Icon(Icons.fitness_center_rounded,
          color: _primary, size: 28),
    );
  }
}

class _Pill extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool done;

  const _Pill({required this.icon, required this.label, required this.done});

  @override
  Widget build(BuildContext context) {
    final color = done ? Colors.grey.shade300 : _primary;
    final bg = done ? Colors.grey.shade100 : _primary.withValues(alpha: 0.1);

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: color,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class _EmptyExercises extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: _primary.withValues(alpha: 0.1),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.fitness_center_rounded,
                color: _primary, size: 36),
          ),
          const SizedBox(height: 16),
          const Text(
            'Nenhum exercicio nesta sessao',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w600,
              color: Color(0xFF1A1A1A),
            ),
          ),
        ],
      ),
    );
  }
}

class _LoadingState extends StatelessWidget {
  const _LoadingState();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: CircularProgressIndicator(color: _primary),
    );
  }
}
