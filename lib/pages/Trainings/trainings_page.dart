import 'package:fitvi_app/components/NavigationBar/navigation_bar_component.dart';
import 'package:fitvi_app/components/TrainingItem/training_item_component.dart';
import 'package:fitvi_app/controller/trainings_controller.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

const _primary = Color(0xFF1abc9c);

class TrainingsPage extends GetView<TrainingsController> {
  const TrainingsPage({super.key});

  String _greeting() {
    final hour = DateTime.now().hour;
    if (hour < 12) return 'Bom dia';
    if (hour < 18) return 'Boa tarde';
    return 'Boa noite';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4FAF8),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const _TrainingsSkeleton();
        }

        final name = controller.user.value?.name ?? '';
        final firstName = name.split(' ').first;
        final trainings = controller.trainings;

        return Stack(
          children: [
            RefreshIndicator(
              color: _primary,
              onRefresh: () => controller.loadTrainings(),
              child: CustomScrollView(
                slivers: [
                  // Header
                  SliverToBoxAdapter(
                    child: Container(
                      padding: const EdgeInsets.fromLTRB(20, 56, 20, 24),
                      decoration: const BoxDecoration(
                        color: _primary,
                        borderRadius: BorderRadius.vertical(
                          bottom: Radius.circular(28),
                        ),
                      ),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${_greeting()},',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 15,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  firstName,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 26,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  trainings.isEmpty
                                      ? 'Crie seu primeiro treino 💪'
                                      : 'Você tem ${trainings.length} treino${trainings.length > 1 ? 's' : ''} cadastrado${trainings.length > 1 ? 's' : ''}',
                                  style: const TextStyle(
                                    color: Colors.white70,
                                    fontSize: 13,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          // Avatar com inicial do nome
                          Container(
                            width: 48,
                            height: 48,
                            decoration: BoxDecoration(
                              color: Colors.white.withValues(alpha: 0.25),
                              shape: BoxShape.circle,
                              border: Border.all(color: Colors.white, width: 2),
                            ),
                            child: Center(
                              child: Text(
                                firstName.isNotEmpty
                                    ? firstName[0].toUpperCase()
                                    : '?',
                                style: const TextStyle(
                                  color: Colors.white,
                                  fontSize: 20,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Título + botão
                  SliverToBoxAdapter(
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 24, 20, 8),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            'Meus treinos',
                            style: TextStyle(
                              fontWeight: FontWeight.bold,
                              fontSize: 20,
                              color: Color(0xFF1A1A1A),
                            ),
                          ),
                          GestureDetector(
                            onTap: () => Get.toNamed('/new-training'),
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                  horizontal: 14, vertical: 8),
                              decoration: BoxDecoration(
                                color: _primary,
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: const Row(
                                children: [
                                  Icon(Icons.add, color: Colors.white, size: 18),
                                  SizedBox(width: 4),
                                  Text(
                                    'Novo treino',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 13,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Lista ou estado vazio
                  if (trainings.isEmpty)
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 100),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Container(
                              width: 96,
                              height: 96,
                              decoration: BoxDecoration(
                                color: _primary.withValues(alpha: 0.10),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.fitness_center_rounded,
                                size: 44,
                                color: _primary,
                              ),
                            ),
                            const SizedBox(height: 20),
                            const Text(
                              'Nenhum treino ainda',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                                color: Color(0xFF1A1A1A),
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'Crie seu primeiro treino e comece\nsua jornada fitness.',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontSize: 14,
                                color: Colors.grey.shade500,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 28),
                            ElevatedButton.icon(
                              onPressed: () => Get.toNamed('/new-training'),
                              icon: const Icon(Icons.add, color: Colors.white),
                              label: const Text(
                                'Criar primeiro treino',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: _primary,
                                padding: const EdgeInsets.symmetric(
                                    horizontal: 24, vertical: 14),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(14),
                                ),
                                elevation: 0,
                              ),
                            ),
                          ],
                        ),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 100),
                      sliver: SliverList(
                        delegate: SliverChildBuilderDelegate(
                          (context, index) => Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: TrainingItemComponent(
                              training: trainings[index],
                              onStart: controller.startSession,
                            ),
                          ),
                          childCount: trainings.length,
                        ),
                      ),
                    ),
                ],
              ),
            ),

            // Navigation bar flutuante
            const Positioned(
              bottom: 16,
              left: 0,
              right: 0,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [NavigationBarComponent()],
              ),
            ),
          ],
        );
      }),
    );
  }
}

// ── Skeleton ──────────────────────────────────────────────────────────────────

class _TrainingsSkeleton extends StatefulWidget {
  const _TrainingsSkeleton();

  @override
  State<_TrainingsSkeleton> createState() => _TrainingsSkeletonState();
}

class _TrainingsSkeletonState extends State<_TrainingsSkeleton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _anim;
  late final Animation<double> _shimmer;

  @override
  void initState() {
    super.initState();
    _anim = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    )..repeat();
    _shimmer = CurvedAnimation(parent: _anim, curve: Curves.easeInOut);
  }

  @override
  void dispose() {
    _anim.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _shimmer,
      builder: (_, __) {
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header placeholder
            Container(
              padding: const EdgeInsets.fromLTRB(20, 56, 20, 28),
              decoration: const BoxDecoration(
                color: _primary,
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(28)),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _bone(width: 80, height: 13, radius: 6),
                        const SizedBox(height: 8),
                        _bone(width: 140, height: 22, radius: 8),
                        const SizedBox(height: 10),
                        _bone(width: 180, height: 12, radius: 6),
                      ],
                    ),
                  ),
                  // Avatar placeholder
                  Container(
                    width: 48,
                    height: 48,
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.25),
                      shape: BoxShape.circle,
                    ),
                  ),
                ],
              ),
            ),

            // Título + botão
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 24, 20, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  _bone(width: 120, height: 20, radius: 8),
                  _bone(width: 100, height: 34, radius: 20),
                ],
              ),
            ),

            // Cards skeleton
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Column(
                  children: [
                    _cardBone(),
                    const SizedBox(height: 12),
                    _cardBone(),
                    const SizedBox(height: 12),
                    _cardBone(short: true),
                  ],
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  Widget _bone({
    required double width,
    required double height,
    required double radius,
  }) {
    final t = _shimmer.value;
    final base = Colors.grey.shade200;
    final highlight = Colors.grey.shade100;

    return Container(
      width: width,
      height: height,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(radius),
        gradient: LinearGradient(
          begin: Alignment(-1 + 2 * t - 0.5, 0),
          end: Alignment(-1 + 2 * t + 0.5, 0),
          colors: [base, highlight, base],
        ),
      ),
    );
  }

  Widget _cardBone({bool short = false}) {
    final t = _shimmer.value;
    final base = Colors.grey.shade200;
    final highlight = Colors.grey.shade100;

    return Container(
      padding: const EdgeInsets.all(18),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _bone(width: 100, height: 12, radius: 6),
              _bone(width: 72, height: 24, radius: 12),
            ],
          ),
          const SizedBox(height: 14),
          // Badges row
          Row(
            children: [
              for (int i = 0; i < (short ? 2 : 4); i++) ...[
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(10),
                    gradient: LinearGradient(
                      begin: Alignment(-1 + 2 * t - 0.5, 0),
                      end: Alignment(-1 + 2 * t + 0.5, 0),
                      colors: [base, highlight, base],
                    ),
                  ),
                ),
                if (i < (short ? 1 : 3))
                  Expanded(
                    child: Container(
                      height: 1.5,
                      color: Colors.grey.shade200,
                    ),
                  ),
              ],
            ],
          ),
          const SizedBox(height: 14),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _bone(width: 80, height: 11, radius: 6),
              _bone(width: 60, height: 11, radius: 6),
            ],
          ),
          const SizedBox(height: 8),
          Container(
            height: 6,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              gradient: LinearGradient(
                begin: Alignment(-1 + 2 * t - 0.5, 0),
                end: Alignment(-1 + 2 * t + 0.5, 0),
                colors: [base, highlight, base],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
