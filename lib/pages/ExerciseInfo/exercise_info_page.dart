import 'package:fitvi_app/constants.dart';
import 'package:fitvi_app/controller/exercise_info_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

const _primary = Color(0xFF1abc9c);
const _bgColor = Color(0xFFF4FAF8);

class ExerciseInfoPage extends GetView<ExerciseInfoController> {
  const ExerciseInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _bgColor,
      body: Obx(() {
        final tse = controller.trainingSessionExercise.value;

        if (tse == null) {
          return const Center(
            child: CircularProgressIndicator(color: _primary),
          );
        }

        final ex = tse.exercise;
        final imageUrl = ex?.image != null
            ? '${Constants.url_image}/exercises/${ex!.image}'
            : null;
        final categories = ex?.categories ?? [];
        final hasObservation =
            tse.observation != null && tse.observation!.isNotEmpty;
        final hasVideo = controller.videoController.value != null &&
            controller.isVideoInitialized.value;

        return CustomScrollView(
          slivers: [
            // Hero image com botão voltar flutuante
            SliverToBoxAdapter(
              child: Stack(
                children: [
                  // Imagem
                  Container(
                    width: double.infinity,
                    height: 300,
                    color: Colors.white,
                    child: imageUrl != null
                        ? Image.network(
                            imageUrl,
                            fit: BoxFit.contain,
                            errorBuilder: (_, __, ___) =>
                                _imageFallback(),
                          )
                        : _imageFallback(),
                  ),
                  // Gradiente na base da imagem
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    height: 80,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Colors.transparent,
                            _bgColor.withValues(alpha: 0.9),
                          ],
                        ),
                      ),
                    ),
                  ),
                  // Botão voltar
                  SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: GestureDetector(
                        onTap: () => Get.back(),
                        child: Container(
                          width: 38,
                          height: 38,
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(12),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withValues(alpha: 0.10),
                                blurRadius: 8,
                                offset: const Offset(0, 2),
                              ),
                            ],
                          ),
                          child: const Icon(
                            Icons.arrow_back_ios_new_rounded,
                            color: Color(0xFF1A1A1A),
                            size: 16,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Conteúdo
            SliverToBoxAdapter(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 4, 20, 40),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Nome + botão vídeo
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            ex?.name ?? '—',
                            style: const TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF1A1A1A),
                              height: 1.2,
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        GestureDetector(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                                horizontal: 12, vertical: 8),
                            decoration: BoxDecoration(
                              color: _primary.withValues(alpha: 0.1),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                Icon(Icons.play_circle_outline_rounded,
                                    color: _primary, size: 18),
                                SizedBox(width: 4),
                                Text(
                                  'Vídeo',
                                  style: TextStyle(
                                    color: _primary,
                                    fontWeight: FontWeight.w600,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),

                    // Categorias / músculos
                    if (categories.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 6,
                        runSpacing: 6,
                        children: categories
                            .map((c) => _MuscleChip(label: c.name ?? ''))
                            .toList(),
                      ),
                    ],

                    // Descrição
                    if (ex?.description != null &&
                        ex!.description!.isNotEmpty) ...[
                      const SizedBox(height: 16),
                      Text(
                        ex.description!,
                        style: TextStyle(
                          fontSize: 14,
                          color: Colors.grey.shade600,
                          height: 1.6,
                        ),
                      ),
                    ],

                    // Observação pessoal
                    if (hasObservation) ...[
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(14),
                        decoration: BoxDecoration(
                          color: Colors.amber.shade50,
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                              color: Colors.amber.shade200, width: 1),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Icon(Icons.sticky_note_2_outlined,
                                color: Colors.amber.shade600, size: 18),
                            const SizedBox(width: 10),
                            Expanded(
                              child: Text(
                                tse.observation!,
                                style: TextStyle(
                                  fontSize: 13,
                                  color: Colors.amber.shade800,
                                  height: 1.5,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],

                    const SizedBox(height: 24),

                    // Label seção
                    Text(
                      'PRESCRIÇÃO',
                      style: TextStyle(
                        color: Colors.grey.shade400,
                        fontSize: 11,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Cards séries / reps
                    Row(
                      children: [
                        Expanded(
                          child: _StatCard(
                            icon: Icons.bar_chart_rounded,
                            value: '${tse.series ?? 0}',
                            label: 'Séries',
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: _StatCard(
                            icon: Icons.repeat_rounded,
                            value: '${tse.repetitions ?? 0}',
                            label: 'Repetições',
                          ),
                        ),
                      ],
                    ),

                    // Player de vídeo (se disponível)
                    if (hasVideo) ...[
                      const SizedBox(height: 24),
                      Text(
                        'DEMONSTRAÇÃO',
                        style: TextStyle(
                          color: Colors.grey.shade400,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.2,
                        ),
                      ),
                      const SizedBox(height: 12),
                      ClipRRect(
                        borderRadius: BorderRadius.circular(16),
                        child: AspectRatio(
                          aspectRatio: controller
                              .videoController.value!.value.aspectRatio,
                          child: VideoPlayer(
                              controller.videoController.value!),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _imageFallback() {
    return Container(
      color: _primary.withValues(alpha: 0.08),
      child: const Center(
        child: Icon(Icons.fitness_center_rounded, color: _primary, size: 60),
      ),
    );
  }
}

// ── Widgets auxiliares ────────────────────────────────────────────────────────

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: _primary.withValues(alpha: 0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: _primary, size: 20),
          ),
          const SizedBox(height: 10),
          Text(
            value,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 26,
              color: Color(0xFF1A1A1A),
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              color: Colors.grey.shade500,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}

class _MuscleChip extends StatelessWidget {
  final String label;
  const _MuscleChip({required this.label});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
      decoration: BoxDecoration(
        color: _primary.withValues(alpha: 0.10),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: _primary.withValues(alpha: 0.25)),
      ),
      child: Text(
        label,
        style: const TextStyle(
          color: _primary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
