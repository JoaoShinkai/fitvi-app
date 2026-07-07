import 'package:fitvi_app/components/ExerciseItem/exercise_item_component.dart';
import 'package:fitvi_app/controller/new_training_controller.dart';
import 'package:fitvi_app/model/session_model.dart';
import 'package:fitvi_app/pages/AddExercise/add_exercise_page.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _primary = Color(0xFF1abc9c);
const _bgGrey = Color(0xFFF0F0F0);

class NewTrainingPage extends GetView<NewTrainingController> {
  const NewTrainingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      return DefaultTabController(
        length: controller.sessions.length,
        child: Scaffold(
          backgroundColor: _bgGrey,
          body: SafeArea(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header
                Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const Text(
                        "Nova ficha",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 24,
                        ),
                      ),
                      TextButton.icon(
                        onPressed: controller.addSession,
                        icon: const Icon(Icons.add, size: 18, color: _primary),
                        label: const Text(
                          "Sessão",
                          style: TextStyle(
                              color: _primary, fontWeight: FontWeight.w600),
                        ),
                      ),
                    ],
                  ),
                ),

                // Tabs de sessão
                TabBar(
                  isScrollable: true,
                  tabAlignment: TabAlignment.start,
                  indicatorColor: _primary,
                  labelColor: _primary,
                  unselectedLabelColor: Colors.grey,
                  labelStyle: const TextStyle(fontWeight: FontWeight.w600),
                  dividerColor: Colors.transparent,
                  tabs: [
                    for (SessionModel session in controller.sessions)
                      Tab(text: session.name),
                  ],
                ),

                const SizedBox(height: 4),

                // Conteúdo das tabs
                Expanded(
                  child: TabBarView(
                    children: [
                      for (SessionModel session in controller.sessions)
                        _SessionContent(
                          session: session,
                          controller: controller,
                        ),
                    ],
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

class _SessionContent extends StatelessWidget {
  final SessionModel session;
  final NewTrainingController controller;

  const _SessionContent({
    required this.session,
    required this.controller,
  });

  @override
  Widget build(BuildContext context) {
    final exercises = session.exercises ?? [];

    return Column(
      children: [
        Expanded(
          child: exercises.isEmpty
              ? _EmptyExercises(
                  onAdd: () => _openAddExercise(context),
                )
              : ListView.builder(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                  // +1 para o card dashed no topo
                  itemCount: exercises.length + 1,
                  itemBuilder: (context, index) {
                    if (index == 0) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: _AddExerciseCard(
                          onTap: () => _openAddExercise(context),
                        ),
                      );
                    }
                    final exercise = exercises[index - 1];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 10),
                      child: ExerciseItem(
                        trainingSessionExercise: exercise,
                        onRemove: () =>
                            controller.removeExercise(session.id, index - 1),
                      ),
                    );
                  },
                ),
        ),

        // Botão salvar
        Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          color: _bgGrey,
          child: Obx(() => ElevatedButton(
                onPressed: controller.isCreatingTraining.value
                    ? null
                    : controller.createTraining,
                style: ElevatedButton.styleFrom(
                  backgroundColor: _primary,
                  disabledBackgroundColor: _primary.withValues(alpha: 0.6),
                  minimumSize: const Size.fromHeight(50),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                  elevation: 0,
                ),
                child: controller.isCreatingTraining.value
                    ? const SizedBox(
                        width: 20,
                        height: 20,
                        child: CircularProgressIndicator(
                            color: Colors.white, strokeWidth: 2),
                      )
                    : const Text(
                        "Salvar",
                        style: TextStyle(
                            color: Colors.white, fontWeight: FontWeight.w600),
                      ),
              )),
        ),
      ],
    );
  }

  void _openAddExercise(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => AddExercisePage(
          addExercise: controller.addExercise,
          index: session.id,
        ),
      ),
    );
  }
}

// ── Card dashed "Adicionar exercício" ─────────────────────────────────────────

class _AddExerciseCard extends StatelessWidget {
  final VoidCallback onTap;
  const _AddExerciseCard({required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: CustomPaint(
        painter: _DashedBorderPainter(
          color: _primary,
          radius: 14,
          dashWidth: 6,
          dashGap: 4,
          strokeWidth: 1.5,
        ),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: _primary.withValues(alpha: 0.04),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Row(
            children: [
              Container(
                width: 52,
                height: 52,
                decoration: BoxDecoration(
                  color: _primary.withValues(alpha: 0.10),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(Icons.add_rounded, color: _primary, size: 26),
              ),
              const SizedBox(width: 14),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Adicionar exercício',
                    style: TextStyle(
                      color: _primary,
                      fontWeight: FontWeight.w600,
                      fontSize: 15,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    'Toque para buscar e adicionar',
                    style: TextStyle(
                      color: _primary.withValues(alpha: 0.6),
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _DashedBorderPainter extends CustomPainter {
  final Color color;
  final double radius;
  final double dashWidth;
  final double dashGap;
  final double strokeWidth;

  const _DashedBorderPainter({
    required this.color,
    required this.radius,
    required this.dashWidth,
    required this.dashGap,
    required this.strokeWidth,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = strokeWidth
      ..style = PaintingStyle.stroke;

    final path = Path()
      ..addRRect(RRect.fromRectAndRadius(
        Rect.fromLTWH(0, 0, size.width, size.height),
        Radius.circular(radius),
      ));

    for (final metric in path.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final double end = (distance + dashWidth).clamp(0, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), paint);
        distance += dashWidth + dashGap;
      }
    }
  }

  @override
  bool shouldRepaint(_DashedBorderPainter old) =>
      old.color != color ||
      old.radius != radius ||
      old.dashWidth != dashWidth ||
      old.dashGap != dashGap ||
      old.strokeWidth != strokeWidth;
}

// ── Empty state ───────────────────────────────────────────────────────────────

class _EmptyExercises extends StatelessWidget {
  final VoidCallback onAdd;

  const _EmptyExercises({required this.onAdd});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 32),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              width: 80,
              height: 80,
              decoration: BoxDecoration(
                color: _primary.withValues(alpha: 0.10),
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.fitness_center_rounded,
                size: 36,
                color: _primary,
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              'Nenhum exercício ainda',
              style: TextStyle(
                fontSize: 17,
                fontWeight: FontWeight.bold,
                color: Color(0xFF1A1A1A),
              ),
            ),
            const SizedBox(height: 8),
            Text(
              'Adicione exercícios para montar\nessa sessão de treino.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade500,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton.icon(
              onPressed: onAdd,
              icon: const Icon(Icons.add, color: Colors.white),
              label: const Text(
                'Adicionar exercício',
                style:
                    TextStyle(color: Colors.white, fontWeight: FontWeight.w600),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: _primary,
                padding:
                    const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                elevation: 0,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
